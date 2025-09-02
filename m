From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypt4gh: init at 1.7
Date: Tue, 02 Sep 2025 14:29:38 +0000
Message-ID: <439484.rc2316275369@nixpkgs.nixlore.dev>
In-Reply-To: <439484.patch.ff959099ad5a@nixpkgs.nixlore.dev>
References: <439484@nixpkgs.nixlore.dev> <439484.patch.ff959099ad5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439484#discussion_r2316275369
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crypt4gh/default.nix b/pkgs/development/python-modules/crypt4gh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-kPXD/SityWscHuRn068E6fFxUjt67cC5VEe5o8wtxwk=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyyaml docopt cryptography pynacl bcrypt ];
> +

Please add the bash completions to the package.
