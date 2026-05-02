From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs-forge: init at 0.4.0
Date: Sat, 02 May 2026 13:56:30 +0000
Message-ID: <512750.rc3176721128@nixpkgs.nixlore.dev>
In-Reply-To: <512750.r4215062891@nixpkgs.nixlore.dev>
References: <512750@nixpkgs.nixlore.dev> <512750.r4215062891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512750#discussion_r3176721128
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pkgs-forge/package.nix b/pkgs/by-name/gi/git-pkgs-forge/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "forge";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-z3T/FzY+9D1156kRuiTzPX1S6ZidYnuqUWFdP5pNtMg=";
> +  };
> +  vendorHash = "sha256-iJ3igNOEbuMaW++yoNVHX29RlGneuFySZ/dm1F9+jec=";
> +
> +  meta = {
> +    description = "Go library and CLI for working with git forges. Supports GitHub, GitLab, Gitea/Forgejo, and Bitbucket Cloud through a single interface.";

Most of this needs to go to `longDescription`, see guidelines for `meta`.
https://github.com/NixOS/nixpkgs/blob/4b2287113c2f9a2331c04899b2e2e5ab92dea9c5/pkgs/README.md?plain=1#L488-L496
