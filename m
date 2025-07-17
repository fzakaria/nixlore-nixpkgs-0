From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 16:38:39 +0000
Message-ID: <425831.rc2213820522@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213787673@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213787673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213820522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> +- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
> +- [Nixpkgs Release Notes]
> +  - [ ] Package update: when the change is major or breaking.
> +- [NixOS Release Notes]
> +  - [ ] Module addition: when adding a new NixOS module.
> +  - [ ] Module update: when the change is significant.
> +- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.
> +

> ``

I tried it - but I don't think it actually helps. After this PR this list is really short already and very well readable - also the list of URLs at the bottom is easily identified as such. Plus, I don't want to limit the position of these links for when this section is split - it could be argued that the links should then become footnotes *in their respective section*, in which case this comment won't work anymore.
