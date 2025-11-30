From: "D3M1S22" <D3M1S22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] affinity: init at 3.0.1
Date: Sun, 30 Nov 2025 13:41:17 +0000
Message-ID: <465881.rc2573663324@nixpkgs.nixlore.dev>
In-Reply-To: <465881.rc2573041655@nixpkgs.nixlore.dev>
References: <465881@nixpkgs.nixlore.dev> <465881.rc2573041655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465881#discussion_r2573663324
X-GitHub-Login: D3M1S22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affinity/package.nix b/pkgs/by-name/af/affinity/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
> +    };
> +
> +    aarch64-darwin = fetchurl {
> +      url  = "https://downloads.affinity.studio/Affinity.dmg";
> +      hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
> +    };
> +  };

Yes the two link are the same but i just structured the code in a way of changes, since affinity just came out, but anyways if you think is better to change to this or even better just go 
```suggestion
  src =  fetchurl {
    url  = "https://downloads.affinity.studio/Affinity.dmg";
    hash = "sha256-Ew3fukQWwKOrl/l7dPy6ZWj9sN592V1l+qep0zvQRIk=";
  };
```
