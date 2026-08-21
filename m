From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:05:09 +0000
Message-ID: <550073.rc3830860592@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830860592
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +              };
> +
> +            });
> +
> +        # Warning(maint/update): bonfire having a huge dependency closure,
> +        # expect a lot of downloads during several minutes.
> +        # Besides, Bonfire takes about one hour to update
> +        # because `deps_nix` somehow triggers some compiling when updating.

https://github.com/code-supply/deps_nix/pull/51 can avoid deps_nix needing to compile a behavior. By extracting deps_nix itself from the project, my testing shows that it doesn't need to compile anything.
