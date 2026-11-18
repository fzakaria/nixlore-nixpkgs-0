From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 13:51:31 +0000
Message-ID: <587981.rc4615027895@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615027895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135131.EG7WddXzW4YaFpk-1_tVhLmdwz0uiZDGAKBBhhgHDwI@z>

> diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
> @@ -0,0 +1,144 @@
> [...]
> +        copytruncate = true;
> +        compress = true;
> +        notifempty = true;
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ pedorich-n ];

Please inherit from the package
