From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:33:39 +0000
Message-ID: <550073.rc3831091343@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3831091343
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/extensions.nix b/pkgs/by-name/bo/bonfire/extensions.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "social"
> +  ]
> +  (
> +    extension:
> +    let
> +      bonfire = generic {
> +        inherit bonfire;
> +        FLAVOUR = extension;

Should we not refer to these as `flavours` then, given that's what upstream calls them? Their use of the term extension seems to be much more granular.
