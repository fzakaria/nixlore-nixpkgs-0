From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsgrep: init at 1.1.2
Date: Mon, 09 Feb 2026 08:56:56 +0000
Message-ID: <486875.rc2781397314@nixpkgs.nixlore.dev>
In-Reply-To: <486875.patch.fb3b077a8289@nixpkgs.nixlore.dev>
References: <486875@nixpkgs.nixlore.dev> <486875.patch.fb3b077a8289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486875#discussion_r2781397314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdnsgrep/package.nix b/pkgs/by-name/pd/pdnsgrep/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-kbX3oTg2OGr4Gj9MEXa2Z7AlYIyv6LNIY4mR06F6OvQ=";
> +  proxyVendor = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Search tool for PowerDNS logs";
> +    homepage = "https://github.com/akquinet/pdnsgrep";

```suggestion
    homepage = "https://github.com/akquinet/pdnsgrep";
    changelog = "https://github.com/akquinet/pdnsgrep/releases/tag/${finalAttrs.src.tag}";
```
