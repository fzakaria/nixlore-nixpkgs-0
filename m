From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypt4gh: init at 1.7
Date: Tue, 02 Sep 2025 16:18:55 +0000
Message-ID: <439484.rc2316583147@nixpkgs.nixlore.dev>
In-Reply-To: <439484.rc2316270500@nixpkgs.nixlore.dev>
References: <439484@nixpkgs.nixlore.dev> <439484.rc2316270500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439484#discussion_r2316583147
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crypt4gh/default.nix b/pkgs/development/python-modules/crypt4gh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-kPXD/SityWscHuRn068E6fFxUjt67cC5VEe5o8wtxwk=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pyyaml docopt cryptography pynacl bcrypt ];
> +
> +  pythonImportsCheck = [ "crypt4gh" ];

I'm a little stuck with the tests - not sure how to make the crypt4gh executable available in the installCheckPhase, if that's the right way to go about running the tests.
