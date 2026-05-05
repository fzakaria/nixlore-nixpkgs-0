From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkpeak: init at 0-unstable-2026-01-12
Date: Tue, 05 May 2026 09:27:58 +0000
Message-ID: <513712.rc3187367558@nixpkgs.nixlore.dev>
In-Reply-To: <513712.patch.e01ca2766bb7@nixpkgs.nixlore.dev>
References: <513712@nixpkgs.nixlore.dev> <513712.patch.e01ca2766bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513712#discussion_r3187367558
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18298,6 +18214,11 @@
>        }
>      ];
>    };
> +  moeleak = {

I suspect that an email is also required, since it will be displayed in many places (e.g. maintainer information of a package returned by <https://search.nixos.org>), though the documentation doesn't explicitly mention that.

And it's expected to align field ordering with existing convention (`email`, `github`, `githubId` and `name`)
