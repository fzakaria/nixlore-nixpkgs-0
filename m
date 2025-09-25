From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloodhound-ce-python: init at 1.8.0
Date: Thu, 25 Sep 2025 05:38:23 +0000
Message-ID: <445823.rc2377791315@nixpkgs.nixlore.dev>
In-Reply-To: <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
References: <445823@nixpkgs.nixlore.dev> <445823.patch.eff98bfcd1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445823#discussion_r2377791315
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -290,6 +290,8 @@ with pkgs;
>  
>    bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
>  
> +  bloodhound-ce-py = with python3Packages; toPythonApplication bloodhound-ce-py;

better use `pkgs/by-name`
