From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mistralai: init at 1.9.11
Date: Fri, 12 Dec 2025 17:07:05 +0000
Message-ID: <470164.rc2614976982@nixpkgs.nixlore.dev>
In-Reply-To: <470164.patch.acedec8ea892@nixpkgs.nixlore.dev>
References: <470164@nixpkgs.nixlore.dev> <470164.patch.acedec8ea892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470164#discussion_r2614976982
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "mistralai";
> +  version = "1.9.11";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-PfnkA8MadW7HnnjfJe5zzqPrFfhmk3c+FrFq2vWcm4o=";
> +  };

fetch src from github instead.
