From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Mon, 30 Mar 2026 22:57:15 +0000
Message-ID: <493089.rc3012590113@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.884591ea2fd8@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.884591ea2fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3012590113
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-certifi/default.nix b/pkgs/development/python-modules/types-certifi/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "types-certifi";
> +  version = "2021.10.8.3";
> +  pyproject = true;
> +
> +  # Building typeshed subpackages from the GitHub repository requires packaging
> +  # https://github.com/typeshed-internal/stub_uploader
> +  # The switch to fetchFromGitHub can be made at once for all applicable types-*
> +  # packages once stub_uploader is packaged

I'll look into this later.
