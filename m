From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: pass `lib` to config function
Date: Sun, 02 Nov 2025 18:12:28 +0000
Message-ID: <457120.rc2484937935@nixpkgs.nixlore.dev>
In-Reply-To: <457120.rc2482427658@nixpkgs.nixlore.dev>
References: <457120@nixpkgs.nixlore.dev> <457120.rc2482427658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457120#discussion_r2484937935
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -131,6 +131,35 @@
> [...]
> +        }
> +
> +    Or, if you need configuration that works with both 25.11 and 25.05:
> +
> +        { pkgs, ... }@args:
> +        let
> +          lib = args.lib or pkgs.lib;
> +        in

...yes, you're quite right, and I'm not sure why that didn't occur to me. Thank you!
