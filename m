From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustcast: init at 0.5.6
Date: Sat, 31 Jan 2026 10:46:02 +0000
Message-ID: <484859.rc2749382419@nixpkgs.nixlore.dev>
In-Reply-To: <484859.patch.9070363bfc88@nixpkgs.nixlore.dev>
References: <484859@nixpkgs.nixlore.dev> <484859.patch.9070363bfc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484859#discussion_r2749382419
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustcast/package.nix b/pkgs/by-name/ru/rustcast/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    apple-sdk
> +  ];
> +
> +  cargoHash = "sha256-87bFzVMPuyOOXahvq6PVhiQLtbrQTfcN0wLtjEDZJmY=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

```suggestion
  meta = {
  changelog = "https://github.com/unsecretised/rustcast/releases/tag/v{finalAttrs.version}"
```

(suggestion) Adding a changelog makes it easier to review PRs that are from for example `r-ryantm`.
