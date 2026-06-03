From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 03 Jun 2026 09:11:01 +0000
Message-ID: <513785.rc3347254407@nixpkgs.nixlore.dev>
In-Reply-To: <513785.patch.037f13c07176@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.patch.037f13c07176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3347254407
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
> @@ -128,6 +128,15 @@ Keycloak through [](#opt-services.keycloak.themes). See the
>  ) and the description of the aforementioned NixOS option for
>  more information.
>  
> +## Secret vault {#module-services-keycloak-vault}

The failing docs builds are from this new anchor, it has to be registered in `nixos/doc/manual/redirects.json`:

```bash
nix-shell nixos/doc/manual --run "redirects add-content module-services-keycloak-vault index.html"
```

I think this should fix it
