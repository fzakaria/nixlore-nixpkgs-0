From: "hendrikheil" <hendrikheil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Thu, 07 Aug 2025 07:26:41 +0000
Message-ID: <431406.rc2259383345@nixpkgs.nixlore.dev>
In-Reply-To: <431406.rc2257434663@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.rc2257434663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2259383345
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bertopic/default.nix b/pkgs/development/python-modules/bertopic/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/MaartenGr/BERTopic/releases/tag/v${version}";
> +    description = "Topic modeling with state-of-the-art transformer models";
> +    homepage = "https://maartengr.github.io/BERTopic/";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

I was looking at other packages and saw there a lot of them that dont specify a maintainer. I'm more than willing to put myself there, however the PR where I add myself to the maintainers list is still pending a final review: https://github.com/NixOS/nixpkgs/pull/429789

I thought it to be bad practice to add myself in two PRs given i dont know which one might be merged first
