From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 22 Sep 2026 09:02:57 +0000
Message-ID: <552103.rc4070004147@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4067190355@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4067190355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4070004147
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/stalwart.md b/nixos/modules/services/mail/stalwart/stalwart.md
> @@ -0,0 +1,220 @@
> [...]
> +Be careful with reconciling, any object not explicitly defined in an object set will be deleted after a reconcile operation.
> +Consider {option}`services.stalwart.provision.objects.<name>.scope` if you need to reconcile some objects of a set without affecting others.
> +
> +A list of every object/singleton and their properties may be found [here](https://stalw.art/docs/ref/).
> +
> +### Proxying {#module-services-stalwart-proxying}
> +
> +If Stalwart is running begind a reverse proxy like Nginx or Caddy, ensure that the proxy is configured to set the `X-Forwarded-For` header to the correct value, and configure Stalwart to accept that:

Fixed in https://github.com/eliasp/nixpkgs/commit/ef6dfe3a223dd21b76307330db583acd6246b9cd

To be merged into this PR once I finished the remaining changes required in `provision.nix` - started finally yesterday.
