From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grocy: 4.5.0 -> 4.6.0
Date: Sun, 08 Mar 2026 14:36:26 +0000
Message-ID: <497612.rc2901917003@nixpkgs.nixlore.dev>
In-Reply-To: <497612.rc2900226909@nixpkgs.nixlore.dev>
References: <497612@nixpkgs.nixlore.dev> <497612.rc2900226909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497612#discussion_r2901917003
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -119,6 +119,37 @@ in
>            '';
>          };
>        };
> +
> +      entryPage = mkOption {
> +        # https://github.com/grocy/grocy/blob/master/config-dist.php#L75-L78

It was a tag, I thought it would be useful as the lines might shift later and the L75-L78 would become invalid. Thoughts?
