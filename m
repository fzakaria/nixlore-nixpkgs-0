From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Fri, 10 Jul 2026 15:58:08 +0000
Message-ID: <539798.rc3560267266@nixpkgs.nixlore.dev>
In-Reply-To: <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev> <539798.patch.75f18644bf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#discussion_r3560267266
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
> @@ -845,12 +839,6 @@ let
>                  --replace-fail "Exec=$unwrapped/bin/godot${suffix}" "Exec=$out/bin/godot${suffix}"
>                ln -s "$unwrapped"/share/icons $out/share/
>  
> -              # ensure dotnet hooks get run

I would like to understand why we needed these hooks to run.
