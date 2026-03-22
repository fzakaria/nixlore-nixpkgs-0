From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 09:36:42 +0000
Message-ID: <499612.rc2971308920@nixpkgs.nixlore.dev>
In-Reply-To: <499612@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971308920
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
> @@ -0,0 +1,106 @@
> [...]
> +            DISABLE_ADDITIONAL_FEATURES = "false";
> +            SECURITY_ENABLELOGIN = "true";
> +          };
> +        };
> +        networking.firewall = {
> +          allowedTCPPorts = [ port ];
> +          allowedUDPPorts = [ port ];
> +        };

```suggestion
        networking.firewall.allowedTCPPorts = [ port ];
```
