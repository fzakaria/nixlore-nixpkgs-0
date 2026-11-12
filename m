From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 12 Nov 2026 23:30:00 +0000
Message-ID: <552103.rc4557719190@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4557719190
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,235 @@
> [...]
> +        NetworkListener = {
> +          reconcile = true;
> +          match = [ "name" ];
> +          objects = {
> +            listener-mgmt = {
> +              name = "management";
> +              protocol = "http";
> +              bind = [ 8080 ];

I think these are an outdated type? The types are bind style strings now like `"[::]:8080"` now
