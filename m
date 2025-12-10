From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Justfile: Initialise Justfile with common commands
Date: Wed, 10 Dec 2025 16:40:44 +0000
Message-ID: <467740.rc2607413700@nixpkgs.nixlore.dev>
In-Reply-To: <467740.rc2607367821@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev> <467740.rc2607367821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740#discussion_r2607413700
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/Justfile b/Justfile
> @@ -0,0 +1,42 @@
> +# Format
> +#
> +# Formats all files
> +fmt:
> +	nix fmt

It's more about discovery than saving keystrokes. The justfile makes you aware of the tools other maintainers use and how they run them.
