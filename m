From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: init at 1.3.9
Date: Sun, 11 Oct 2026 00:07:33 +0000
Message-ID: <565860.rc4239670011@nixpkgs.nixlore.dev>
In-Reply-To: <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev> <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860#discussion_r4239670011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/soloist.nix b/nixos/modules/services/audio/soloist.nix
> @@ -0,0 +1,220 @@
> [...]
> +          "ptrace"
> +        ];
> +        UMask = "0077";
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ tlvince ];

Please inherit from the package
