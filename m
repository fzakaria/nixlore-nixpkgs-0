From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 22:56:58 +0000
Message-ID: <462775.rc2539878133@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2539864320@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2539864320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539878133
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-ipv6-slaac.nix b/nixos/tests/containers-ipv6-slaac.nix
> @@ -0,0 +1,181 @@
> [...]
> +              IPv6PrivacyExtensions = true;
> +            };
> +          };
> +
> +          networking.firewall.allowedTCPPorts = [ 80 ];
> +
> +          services.httpd.enable = true;
> +          services.httpd.adminAddr = "foo@example.org";

That being said, I'll see whether I can remove some settings that aren't strictly needed.
