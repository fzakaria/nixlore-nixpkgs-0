From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Wed, 24 Sep 2025 13:04:51 +0000
Message-ID: <444295.rc2375731570@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2375731570
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-agxJs1D+UyU84//JINychrYmH19W31mpMP0wHmrJuIk=";
> +  };
> +
> +  # Fix upstream bad packaging
> +  patches = [
> +    ./pyproject.patch
> +  ];
> +

```suggestion
```
(and remove the patch file)
