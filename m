From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 16:39:30 +0000
Message-ID: <588955.rc4721782020@nixpkgs.nixlore.dev>
In-Reply-To: <588955.rc4721294021@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev> <588955.rc4721294021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#discussion_r4721782020
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commlink_6/package.nix b/pkgs/by-name/co/commlink_6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  dontVersionCheck = true; # the resulting binary doesnt has any flags

Someone wanted a version check hook. I've added it. However, the VersionCheckHook doesn't work.So I've deactivated it.
