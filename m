From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add system clipboard support
Date: Sat, 25 Jul 2026 11:37:17 +0000
Message-ID: <545553.rc3650109406@nixpkgs.nixlore.dev>
In-Reply-To: <545553.patch.93b681203026@nixpkgs.nixlore.dev>
References: <545553@nixpkgs.nixlore.dev> <545553.patch.93b681203026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545553#discussion_r3650109406
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -103,7 +104,9 @@ symlinkJoin {
>    nativeBuildInputs = [ makeBinaryWrapper ];
>  
>    postBuild = ''
> -    wrapProgram $out/bin/hx --set HELIX_RUNTIME "${runtimeDir}"
> +    wrapProgram $out/bin/hx \

xsel builds on darwin, but maybe make this linux only  ?
