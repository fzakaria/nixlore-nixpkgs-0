From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formulas: init at 1.3.4
Date: Fri, 14 Aug 2026 10:35:58 +0000
Message-ID: <552348.rc3782986266@nixpkgs.nixlore.dev>
In-Reply-To: <552348.patch.6435307ab70d@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev> <552348.patch.6435307ab70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348#discussion_r3782986266
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-restbuilder/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-gm3TxcKorRBn1UcqlZtfjBAshNTE1smgLseSM7dddC0=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ sphinx ];
> +
> +  postPatch = ''

add comments for this
