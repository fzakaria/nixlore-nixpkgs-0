From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sat, 22 Nov 2025 12:56:56 +0000
Message-ID: <458884.rc2553126257@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2553110173@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2553110173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2553126257
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,69 @@
> [...]
> +        proxyPass = "http://127.0.0.1:8080/spreed";
> +        extraConfig = ''
> +          proxy_set_header Upgrade $http_upgrade;
> +          proxy_set_header Connection "Upgrade";
> +        '';
> +      };
> +    };
> +  };

Ah okay, I didn't look into that (even though I have it enabled for all vhosts) :see_no_evil:
