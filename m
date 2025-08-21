From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Thu, 21 Aug 2025 09:59:38 +0000
Message-ID: <433695.rc2290545455@nixpkgs.nixlore.dev>
In-Reply-To: <433695.rc2278788044@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.rc2278788044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2290545455
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,44 @@
> [...]
>  # See https://github.com/NixOS/rfcs/pull/49 for details.
> +
> +# In lieu of performance considerations, the implementation in this file would
> +# likely have been more concise and expressive. Unfortunately, an implication
> +# of that would be that in order for some attributes to evaluate, some files
> +# that are in essence unnecessary for that evaluation would be nonetheless
> +# evaluated to some extent. So in the trade-off between expressivity and
> +# performance, performance was chosen and therefore this file is quite literal.

I've rewritten the whole comment :sweat_smile:
