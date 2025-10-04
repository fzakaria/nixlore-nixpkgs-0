From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 04 Oct 2025 09:24:56 +0000
Message-ID: <447536.rc2403874329@nixpkgs.nixlore.dev>
In-Reply-To: <447536.rc2403296301@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.rc2403296301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403874329
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,180 @@ let
> [...]
> +                }
> +              else
> +                functor;
> +            description = if description == null then self.name else description;
> +          };
> +
> +        makeExtensibleOptionType =
> +          rattrs:

What do you think about `prev`?
