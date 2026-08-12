From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Wed, 12 Aug 2026 21:29:15 +0000
Message-ID: <550774.rc3770475650@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3770475650
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,230 @@
> [...]
> +        }
> +      ];
> +    };
> +  };
> +in
> +buildNpmPackage (finalAttrs: {
> +  pname = "prime-agent";
> +  version = "0.7.1";

And a new release https://github.com/PrimeIntellect-ai/prime-agent/releases/tag/v0.7.2 😁
