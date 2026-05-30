From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheese-paper: init at 1.0.0-unstable-2026-08-16
Date: Sat, 30 May 2026 22:40:13 +0000
Message-ID: <526096.rc3329416299@nixpkgs.nixlore.dev>
In-Reply-To: <526096.patch.661ea6e94893@nixpkgs.nixlore.dev>
References: <526096@nixpkgs.nixlore.dev> <526096.patch.661ea6e94893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526096#discussion_r3329416299
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cheese-paper/package.nix b/pkgs/by-name/ch/cheese-paper/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/ByteOfBrie/cheese-paper.git";
> +    tag = finalAttrs.version;
> +    hash = "sha256-f+9/IGFU4Qb8g2wXlyYTSjQZritvWhR62C8iYyxhTV8=";
> +    fetchLFS = true;
> +  };

```suggestion
  src = fetchFromCodeberg {
    owner = "ByteOfBrie";
    repo = "cheese-paper";
    tag = finalAttrs.version;
    hash = "sha256-f+9/IGFU4Qb8g2wXlyYTSjQZritvWhR62C8iYyxhTV8=";
    fetchLFS = true;
  };
```
