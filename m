From: "jerivl" <jerivl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pierrejo: init at 0-unstable-2026-05-25
Date: Tue, 26 May 2026 13:55:42 +0000
Message-ID: <524378.rc3304198307@nixpkgs.nixlore.dev>
In-Reply-To: <524378.patch.e690b4e80c80@nixpkgs.nixlore.dev>
References: <524378@nixpkgs.nixlore.dev> <524378.patch.e690b4e80c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524378#discussion_r3304198307
X-GitHub-Login: jerivl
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

This should be `license = lib.licenses.asl20`. See https://github.com/pierrecomputer/pierre/blob/main/packages/diffs/LICENSE.md
