From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: init at 3.8.3
Date: Sun, 25 Jan 2026 23:35:04 +0000
Message-ID: <474728.rc2726021982@nixpkgs.nixlore.dev>
In-Reply-To: <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
References: <474728@nixpkgs.nixlore.dev> <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474728#discussion_r2726021982
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
> +    inherit version src;
> +    pname = "cc-switch";
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      pnpm = pnpm_10;
> +      fetcherVersion = 1;

```suggestion
      fetcherVersion = 3;
```
