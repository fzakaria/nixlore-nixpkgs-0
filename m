From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumno: init at 0-unstable-2025-08-13
Date: Thu, 14 Aug 2025 05:47:54 +0000
Message-ID: <433540.rc2275548846@nixpkgs.nixlore.dev>
In-Reply-To: <433540.patch.b822353e11d7@nixpkgs.nixlore.dev>
References: <433540@nixpkgs.nixlore.dev> <433540.patch.b822353e11d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433540#discussion_r2275548846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  gtk3,
> +  cairo,
> +  atk,
> +  pango,
> +  harfbuzz,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage {
```
