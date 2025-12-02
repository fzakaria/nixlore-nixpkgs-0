From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Tue, 02 Dec 2025 19:00:13 +0000
Message-ID: <466509.rc2582465274@nixpkgs.nixlore.dev>
In-Reply-To: <466509.rc2582277536@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.rc2582277536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2582465274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/meshtastic.md b/nixos/modules/services/networking/meshtastic.md
> @@ -0,0 +1,51 @@
> [...]
> +      };
> +    };
> +  };
> +}
> +```
> +
> +This configuration starts the Meshtasticd server on port `4403` and the web
> +interface on port `9443`.

That said, I'm not in favor of adding a reverse proxy configuration within this module. I will add a few words in the documentation about that.
