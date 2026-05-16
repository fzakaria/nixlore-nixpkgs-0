From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] malwoverview: 6.1.1 -> 8.0.1
Date: Sat, 16 May 2026 21:57:06 +0000
Message-ID: <515976.rc3253616789@nixpkgs.nixlore.dev>
In-Reply-To: <515976.patch.ad333221a5e1@nixpkgs.nixlore.dev>
References: <515976@nixpkgs.nixlore.dev> <515976.patch.ad333221a5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515976#discussion_r3253616789
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/malwoverview/package.nix b/pkgs/by-name/ma/malwoverview/package.nix
> @@ -1,30 +1,32 @@
> [...]
> -    hash = "sha256-43LcrP89vhVFDRRRItFL6hl++mvdGoPugMwD3TEOSE0=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yIlKrZaIJmz3INGTrk+ydU+8gjAt54glSteMUrXSAgU=";
>    };
>  
>    pythonRemoveDeps = [
>      "pathlib"
>    ];

Shouldn't be no longer necessary since they don't include it in their `requirements.txt` anymore.
