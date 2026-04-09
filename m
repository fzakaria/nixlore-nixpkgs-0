From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] context7-mcp: 2.1.6 -> 2.1.7
Date: Thu, 09 Apr 2026 11:41:18 +0000
Message-ID: <507353.rc3057525199@nixpkgs.nixlore.dev>
In-Reply-To: <507353.rc3055393746@nixpkgs.nixlore.dev>
References: <507353@nixpkgs.nixlore.dev> <507353.rc3055393746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507353#discussion_r3057525199
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context7-mcp/package.nix b/pkgs/by-name/co/context7-mcp/package.nix
> @@ -62,28 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
> -  installCheckPhase = ''

Done :)
