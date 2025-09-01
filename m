From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sus-compiler: 0.2.1 -> 0.3.0-unstable-2025-08-28
Date: Mon, 01 Sep 2025 22:37:31 +0000
Message-ID: <439165.rc2314622838@nixpkgs.nixlore.dev>
In-Reply-To: <439165.patch.3cea104d9e39@nixpkgs.nixlore.dev>
References: <439165@nixpkgs.nixlore.dev> <439165.patch.3cea104d9e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439165#discussion_r2314622838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sus-compiler/package.nix b/pkgs/by-name/su/sus-compiler/package.nix
> @@ -29,10 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ln -s ${./Cargo.lock} Cargo.lock
>    '';
>  
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgram = "${placeholder "out"}/bin/sus_compiler";
> -

could you instead leave this as a comment?
