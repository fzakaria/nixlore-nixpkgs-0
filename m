From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 23:28:13 +0000
Message-ID: <442049.rc2342572027@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2342572027
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  chromaprint,

Sorry for the bad example. Since it's a Python package and you already import `python313Packages`, you won't need this line.
```suggestion
```
