From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pierrejo: init at 0-unstable-2026-05-25
Date: Wed, 27 May 2026 08:52:20 +0000
Message-ID: <524378.rc3309659882@nixpkgs.nixlore.dev>
In-Reply-To: <524378.rc3304198307@nixpkgs.nixlore.dev>
References: <524378@nixpkgs.nixlore.dev> <524378.rc3304198307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524378#discussion_r3309659882
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pierrejo/package.nix b/pkgs/by-name/pi/pierrejo/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +        ];
> +      });
> +  };
> +
> +  meta = {
> +    description = "Pierre diffs integration layer for Forgejo";
> +    homepage = "https://github.com/harivansh-afk/pierrejo";
> +    license = lib.licenses.unfree;

No; https://github.com/harivansh-afk/pierrejo have any LICENSE file, we should consider this as unfree.
This has nothing to do with the fact that the primary dependency package for this software is Apache-2.0

btw, I request to use some of OSS license to author. ref: https://git.harivan.sh/harivansh-afk/pierrejo/issues/6
