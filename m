From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Fri, 26 Jun 2026 07:21:20 +0000
Message-ID: <527621.rc3479794732@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473821072@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473821072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3479794732
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,445 @@
> [...]
> +              port = config.services.redis.servers.matrix-synapse.port;
> +            };
> +            tls_certificate_path = "${bundle}/cert.pem";
> +            tls_private_key_path = "${bundle}/key.pem";
> +            public_baseurl = "https://${synapseDomain}:8448";
> +
> +            # Delegate authentication to MAS
> +            experimental_features.msc3861 = {

Done
