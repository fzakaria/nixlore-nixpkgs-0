From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Tue, 07 Oct 2025 07:22:29 +0000
Message-ID: <448844.rc2409648222@nixpkgs.nixlore.dev>
In-Reply-To: <448844.patch.7462f05a96a2@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev> <448844.patch.7462f05a96a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#discussion_r2409648222
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -63,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace src/greeter.rs --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
> +    substituteInPlace src/greeter.rs --replace-fail '/usr/bin/orca' '${lib.getExe orca}'

:+1:
