From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Sun, 11 Jan 2026 21:21:53 +0000
Message-ID: <478873.rc2680307278@nixpkgs.nixlore.dev>
In-Reply-To: <478873.rc2679943106@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev> <478873.rc2679943106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#discussion_r2680307278
X-GitHub-Login: thunze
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

Because `gpl2` is deprecated.
