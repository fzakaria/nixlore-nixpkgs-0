From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Sun, 11 Jan 2026 17:29:11 +0000
Message-ID: <478873.rc2679943106@nixpkgs.nixlore.dev>
In-Reply-To: <478873.patch.00fc3430ee46@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev> <478873.patch.00fc3430ee46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#discussion_r2679943106
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -2,41 +2,42 @@
> [...]
> +
>    pythonImportsCheck = [ "scspell" ];
>  
>    meta = {
>      description = "Spell checker for source code";
>      homepage = "https://github.com/myint/scspell";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl2Only;

Why `gpl2Only`?
