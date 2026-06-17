From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme-redirect: init at 0.8.1
Date: Wed, 17 Jun 2026 20:01:16 +0000
Message-ID: <531236.rc3431089726@nixpkgs.nixlore.dev>
In-Reply-To: <531236.patch.d69cf93ab4b9@nixpkgs.nixlore.dev>
References: <531236@nixpkgs.nixlore.dev> <531236.patch.d69cf93ab4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531236#discussion_r3431089726
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acme-redirect/package.nix b/pkgs/by-name/ac/acme-redirect/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installManPage acme-redirect.1 acme-redirect.d.5 acme-redirect.conf.5
> +  '';
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "Tiny http daemon that answers acme challenges and redirects everything else to https";

```suggestion
    description = "Tiny http daemon that answers acme challenges and redirects everything else to https";
    changelog = "https://github.com/kpcyrd/acme-redirect/releases/tag/${finalAttrs.src.tag}";
```
