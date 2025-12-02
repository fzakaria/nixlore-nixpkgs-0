From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Tue, 02 Dec 2025 18:02:23 +0000
Message-ID: <466509.rc2582277536@nixpkgs.nixlore.dev>
In-Reply-To: <466509.patch.016fb4b0180e@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.patch.016fb4b0180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2582277536
X-GitHub-Login: SuperSandro2000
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

Does it listen on 0.0.0.0 or 127.0.0.1? Also a nginx with TLS might be nice especially if there is more to do than just these two things.
