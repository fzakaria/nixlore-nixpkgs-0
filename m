From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.58.0 -> 0.58.5
Date: Thu, 27 Nov 2025 01:56:22 +0000
Message-ID: <460795.rc2566944175@nixpkgs.nixlore.dev>
In-Reply-To: <460795.rc2566705428@nixpkgs.nixlore.dev>
References: <460795@nixpkgs.nixlore.dev> <460795.rc2566705428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460795#discussion_r2566944175
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -73,6 +74,10 @@ buildGo124Module rec {
>      "netgo"
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";

sweet, done!
