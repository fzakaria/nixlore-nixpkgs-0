From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 17:34:00 +0000
Message-ID: <539798.rc3553593048@nixpkgs.nixlore.dev>
In-Reply-To: <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev> <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#discussion_r3553593048
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -594,7 +593,6 @@ let
>                sdl3
>              ]
>            )
> -          ++ lib.optionals (editor && withMono) dotnet-sdk.packages

I think this is needed for `fetch-deps` to stop it from pulling sdk packages into deps.json?
