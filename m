From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sus-compiler: 0.2.1 -> 0.3.0-unstable-2025-08-28
Date: Tue, 02 Sep 2025 15:03:39 +0000
Message-ID: <439165.rc2316374961@nixpkgs.nixlore.dev>
In-Reply-To: <439165.rc2314622838@nixpkgs.nixlore.dev>
References: <439165@nixpkgs.nixlore.dev> <439165.rc2314622838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439165#discussion_r2316374961
X-GitHub-Login: philiptaron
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

I conditioned it on being stable (well, on not being unstable).
