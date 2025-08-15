From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctv-viewer: init at 0.1.9-unstable-2025-06-13
Date: Fri, 15 Aug 2025 17:06:58 +0000
Message-ID: <433424.rc2279513937@nixpkgs.nixlore.dev>
In-Reply-To: <433424.patch.b5d89e21c9f7@nixpkgs.nixlore.dev>
References: <433424@nixpkgs.nixlore.dev> <433424.patch.b5d89e21c9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433424#discussion_r2279513937
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -24995,6 +24995,12 @@
> [...]
>      name = "Nicola Squartini";
>    };
> +  teohz = {
> +    email = "gitstuff@teohz.com";
> +    github = "teohz";
> +    githubId = 77596774;
> +    name = "Teohz";
> +  };

According to the contribution guidelines, the addition to the maintainer list should be a separate commit before the main commit.

https://github.com/NixOS/nixpkgs/tree/nixos-unstable/maintainers#how-to-become-a-maintainer
