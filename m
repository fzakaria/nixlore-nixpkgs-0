From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sat, 20 Jun 2026 21:00:44 +0000
Message-ID: <520174.rc3447498677@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3414862281@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3414862281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3447498677
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -1,6 +1,7 @@
>  { lib }:
>  # Simple internal type checks for meta.
> -# This file is not a stable interface and may be changed arbitrarily.
> +# This file is only intended for internal nixpkgs use. It is not a stable
> +# interface and may be changed arbitrarily.

Sounds good.
