From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Sun, 16 Aug 2026 18:16:07 +0000
Message-ID: <550073.rc3792493771@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3792493771
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bonfire.nix b/nixos/modules/services/web-apps/bonfire.nix
> @@ -0,0 +1,524 @@
> [...]
> +                    0
> +                    0
> +                    0
> +                    0
> +                    0
> +                    0
> +                    0
> +                  ];

If preferred, this could use `lib.genList (_: 0) 8`.

I'd probably keep the `defaultText` unchanged, though, to avoid end-user confusion.
