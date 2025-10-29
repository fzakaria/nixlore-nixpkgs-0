From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Wed, 29 Oct 2025 15:41:54 +0000
Message-ID: <448026.rc2473895069@nixpkgs.nixlore.dev>
In-Reply-To: <448026.rc2417235821@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.rc2417235821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2473895069
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,144 @@
> [...]
> +                type = types.str;
> +                description = "Member's site URL";
> +              };
> +            };
> +          }
> +        );
> +        description = "List of members in the webring";
> +      };

The order is important, since it's a webring. I could enforce the uniqueness of members with an assertion. Thank you for the idea!
