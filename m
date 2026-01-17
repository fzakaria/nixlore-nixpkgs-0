From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 17 Jan 2026 16:16:42 +0000
Message-ID: <478109.rc2701254670@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.d90e24b2385d@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.d90e24b2385d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2701254670
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
> @@ -1,6 +1,7 @@
>  # This file contains type hints that can be prepended to Nix test scripts so they can be type
>  # checked.
>  
> +import warnings

Seems like an unused import?
