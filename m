From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.telethon, mautrix-telethon: fix build
Date: Sat, 14 Mar 2026 17:28:59 +0000
Message-ID: <499456.rc2935560467@nixpkgs.nixlore.dev>
In-Reply-To: <499456.rc2935432052@nixpkgs.nixlore.dev>
References: <499456@nixpkgs.nixlore.dev> <499456.rc2935432052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499456#discussion_r2935560467
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,31 +1,46 @@
> [...]
> +        changelog = "https://github.com/tulir/Telethon/releases/tag/${finalAttrs.src.tag}";
> +      };
> +    }
> +  );
> +
> +  ruamel-yaml = python3.pkgs.ruamel-yaml.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      version = "0.18.17";

Turns out we could. Updated.
