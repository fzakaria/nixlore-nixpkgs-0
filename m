From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 09:31:13 +0000
Message-ID: <559588.rc3966792458@nixpkgs.nixlore.dev>
In-Reply-To: <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3966792458
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.md b/nixos/modules/services/networking/netbird/netbird-relay.md
> @@ -0,0 +1,114 @@
> [...]
> +## Quickstart {#module-services-netbird-relay-quickstart}
> +
> +You can run the relay directly, or behind a reverse proxy, like `traefik`.
> +
> +To run it directly, you'll have to run it on HTTPS port (443) and it will need the TLS certificates. Which you can configure using the `acme` module.
> +
> +In the following example, we can see the `traefik` route and the relay configuration.
> +The operator should configure the TLS for the domain used by the relay, whether it's via `trafik` itself or using the `acme` module.

```suggestion
The operator should configure the TLS for the domain used by the relay, whether it's via `traefik` itself or using the `acme` module.
```
