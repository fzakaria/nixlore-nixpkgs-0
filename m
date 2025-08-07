From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Thu, 07 Aug 2025 07:39:18 +0000
Message-ID: <431406.rc2259416599@nixpkgs.nixlore.dev>
In-Reply-To: <431406.rc2257434663@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.rc2257434663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2259416599
X-GitHub-Login: acid-bong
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

Add yourself to maintainers for proper evaluation and, after one of these PRs get merged, remove the "maintainers: add XXX" commit from the rest.

> there a lot of them that dont specify a maintainer

They became orphaned after the maintainer(s) removed themselves either from the package's metadata or entirely from Nixpkgs. New packages can't be orphaned at birth.
