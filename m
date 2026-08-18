From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Tue, 18 Aug 2026 16:03:31 +0000
Message-ID: <470684.rc3805808749@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc3804043995@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc3804043995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r3805808749
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # avoid reading the version from git to avoid fetching all tags
> +  makeFlags = [
> +    "TAG=${finalAttrs.version}"
> +    "BRANCH="
> +    "CHANGES="
> +  ];
> +
> +  # make install would use /usr/bin

With regards to the activity of the upstream package I'd highly doubt that
