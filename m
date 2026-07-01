From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Wed, 01 Jul 2026 08:50:49 +0000
Message-ID: <537035.rc3504504451@nixpkgs.nixlore.dev>
In-Reply-To: <537035@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3504504451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/tw/package.nix b/pkgs/by-name/tw/tw/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # tailwindcss version, and would prevent independent upgrades of tw
> +  # and tailwindcss.
> +  doCheck = false;
> +
> +  minimalOCamlVersion = "5.2";
> +  duneVersion = "3";
> +
> +  strictDeps = true;

```suggestion
```
Already enabled by default by `buildDunePackage`.
