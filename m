From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] affinity: init at 3.0.1
Date: Sat, 20 Dec 2025 11:29:26 +0000
Message-ID: <465881.rc2637059446@nixpkgs.nixlore.dev>
In-Reply-To: <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
References: <465881@nixpkgs.nixlore.dev> <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465881#discussion_r2637059446
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affinity/package.nix b/pkgs/by-name/af/affinity/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  undmg,
> +}:
> +
> +let
> +  # Binary DMGs for each Darwin arch
> +  macOSDmg = fetchurl {
> +    url = "https://downloads.affinity.studio/Affinity.dmg";
> +    hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";

```suggestion
    hash = "sha256-Tq7lXpJXb+EAy2k5s+MHLIHROLYAPufNT7UThSGTTMg=";
```

Hash seems to have changed due to new version. Application reports the version as "3.0.2.3912", so you should change the version number as well.
