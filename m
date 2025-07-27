From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkik: init at 0.5.0
Date: Sun, 27 Jul 2025 14:36:42 +0000
Message-ID: <428757.rc2234012754@nixpkgs.nixlore.dev>
In-Reply-To: <428757.patch.66c87bfce218@nixpkgs.nixlore.dev>
References: <428757@nixpkgs.nixlore.dev> <428757.patch.66c87bfce218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428757#discussion_r2234012754
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkik/package.nix b/pkgs/by-name/rk/rkik/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +      current offset between your system clock and one or more NTP
> +      servers — without root, without sync, and without installing
> +      anything heavyweight?
> +
> +      RKIK is a Rust-based CLI tool designed for stateless and passive
> +      NTP inspection, just as dig or ping are for DNS and ICMP.
> +    '';
> +    homepage = "https://github.com/aguacero7/rkik";

```suggestion
    homepage = "https://github.com/aguacero7/rkik";
    changelog = "https://github.com/aguacero7/rkik/releases/tag/v${finalAttrs.version}";
```
