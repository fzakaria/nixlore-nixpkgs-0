From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkik: init at 0.5.0
Date: Sun, 27 Jul 2025 10:54:48 +0000
Message-ID: <428757.rc2233911022@nixpkgs.nixlore.dev>
In-Reply-To: <428757.patch.66c87bfce218@nixpkgs.nixlore.dev>
References: <428757@nixpkgs.nixlore.dev> <428757.patch.66c87bfce218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428757#discussion_r2233911022
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkik/package.nix b/pkgs/by-name/rk/rkik/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MVNqc0IHFZTi3Vz1OeKeRrKbk4kcM3GvfTPajs+FHew=";
> +  };
> +
> +  cargoHash = "sha256-CuFQFHN9O/bnZ32sQoj4aduLECpKmBXfJt5n0IH/5Tc=";
> +
> +  meta = {
> +    description = "Rusty Klock Inspection Kit";

```suggestion
    description = "Command-line tool for querying NTP servers and comparing clock offsets";
```
