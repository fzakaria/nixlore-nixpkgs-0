From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palettum: init at 0.6.1
Date: Sun, 27 Jul 2025 08:15:03 +0000
Message-ID: <428795.rc2233856394@nixpkgs.nixlore.dev>
In-Reply-To: <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
References: <428795@nixpkgs.nixlore.dev> <428795.patch.dc01c7e26fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428795#discussion_r2233856394
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palettum/package.nix b/pkgs/by-name/pa/palettum/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "console-0.15.11" = "sha256-1e4XURp8GNG8OGBfz2dhXp4Fg5tydJ5yGHXCpR0JEZY=";
> +      "indicatif-0.17.11" = "sha256-K4exo6JnyNbpe1l+hFFzwylAorPFQ/xkQMj/0vHssk0=";
> +    };
> +  };

```suggestion
  cargoHash = "";
```

fetch cargo hash.
