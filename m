From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fsl-avwutils: init at 2209.6
Date: Wed, 06 May 2026 19:13:50 +0000
Message-ID: <510067.rc3196849476@nixpkgs.nixlore.dev>
In-Reply-To: <510067.patch.02c92da4fdbd@nixpkgs.nixlore.dev>
References: <510067@nixpkgs.nixlore.dev> <510067.patch.02c92da4fdbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510067#discussion_r3196849476
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsl-armawrap/package.nix b/pkgs/by-name/fs/fsl-armawrap/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitLab {
> +    domain = "git.fmrib.ox.ac.uk";
> +    owner = "fsl";
> +    repo = "armawrap";
> +    rev = finalAttrs.version;

Prefer `tag` to `rev` for git tags.
