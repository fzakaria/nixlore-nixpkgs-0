From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian-headless: init at 0.0.14
Date: Thu, 02 Jul 2026 12:29:21 +0000
Message-ID: <537074.rc3512996022@nixpkgs.nixlore.dev>
In-Reply-To: <537074.patch.39f82096d8d8@nixpkgs.nixlore.dev>
References: <537074@nixpkgs.nixlore.dev> <537074.patch.39f82096d8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537074#discussion_r3512996022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 3;

```suggestion
    fetcherVersion = 4;
```
lets start with 4, also please update the vendor hash
