From: "DeusProx" <DeusProx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 14 Sep 2026 20:51:18 +0000
Message-ID: <552103.rc4009477665@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4006647605@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4006647605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4009477665
X-GitHub-Login: DeusProx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,200 @@
> [...]
> +          variant "update" {
> +            object = name;
> +            value = value;
> +          }
> +        ) cfg.singletons
> +        ++ lib.mapAttrsToList (
> +          name: value:
> +          variant (if value.reconcile then "reconcile" else "upsert") {

Only found it by accident when playing around with this PR for my new setup.

I'm really impressed how all of this nix code is done. Thanks for your work. I'm looking forward to the merge!
