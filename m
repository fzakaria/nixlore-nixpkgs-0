From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Mon, 28 Sep 2026 14:21:56 +0000
Message-ID: <462231.rc4123261236@nixpkgs.nixlore.dev>
In-Reply-To: <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev> <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#discussion_r4123261236
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/umap.nix b/nixos/modules/services/web-apps/umap.nix
> @@ -0,0 +1,528 @@
> [...]
> +        wildcard certificate covering `*.example.com`, which avoids requesting a
> +        separate certificate per subdomain and hitting the Let's Encrypt
> +        [rate limit](https://letsencrypt.org/docs/rate-limits).
> +
> +        *The referenced certificate must already be defined in
> +        [](#opt-security.acme.certs).*
> +      '';
> +    };

Why add this single specific option instead of just pointing the users to `services.nginx.virtualHosts.${domain}` instead?
