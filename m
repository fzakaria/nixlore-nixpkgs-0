From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 23:47:25 +0000
Message-ID: <500863.rc2950109081@nixpkgs.nixlore.dev>
In-Reply-To: <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
References: <500863@nixpkgs.nixlore.dev> <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500863#discussion_r2950109081
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      tokens in git repositories and files. It is a drop-in replacement for
> +      gitleaks, built by the same authors with improved performance and
> +      additional detection features.
> +    '';
> +    homepage = "https://github.com/betterleaks/betterleaks";
> +    changelog = "https://github.com/betterleaks/betterleaks/releases/tag/${src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kallevmercury ];

We want to avoid adding new package that have no maintainer attached to it, if you are a new to nixpkgs, please see [how to become a maintainer](https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer)
