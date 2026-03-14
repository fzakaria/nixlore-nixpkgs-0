From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 17:21:35 +0000
Message-ID: <499456.rc2935552004@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935429067@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935429067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935552004
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
> +        repo = "Telethon";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
> +      };
> +      dontUsePytestCheck = true;
> +      meta = {
> +        changelog = "https://github.com/tulir/Telethon/releases/tag/${finalAttrs.src.tag}";
> +      };

It should merge into the other `meta` attrs. You may be right about the switch to github fixing it. I'll take a look.
