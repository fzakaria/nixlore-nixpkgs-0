From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] context7-mcp: 2.1.6 -> 2.1.7
Date: Thu, 09 Apr 2026 03:58:14 +0000
Message-ID: <507353.rc3055393746@nixpkgs.nixlore.dev>
In-Reply-To: <507353.patch.aae94c5c77ff@nixpkgs.nixlore.dev>
References: <507353@nixpkgs.nixlore.dev> <507353.patch.aae94c5c77ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507353#discussion_r3055393746
X-GitHub-Login: khaneliman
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

would prefer splitting up the changes into separate commits for the bump and the version check change
