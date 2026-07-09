From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 21:16:06 +0000
Message-ID: <539798.rc3554866187@nixpkgs.nixlore.dev>
In-Reply-To: <539798.rc3553593048@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev> <539798.rc3553593048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#discussion_r3554866187
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -594,7 +593,6 @@ let
>                sdl3
>              ]
>            )
> -          ++ lib.optionals (editor && withMono) dotnet-sdk.packages

You mean the line or the change? The change is needed (I suppose) because .NET SDK is no longer needed at runtime. Godot will automatically detect and use an installed .NET SDK if there's one. I'm just not sure what is deps.json to answer directly, sorry (I'm kind of new to Nix).
