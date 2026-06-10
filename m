From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Wed, 10 Jun 2026 05:50:49 +0000
Message-ID: <529027.rc3385821277@nixpkgs.nixlore.dev>
In-Reply-To: <529027.rc3382132841@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.rc3382132841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3385821277
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "aioptdevices";
> +    tag = "v2026.03.2";
> +    hash = "sha256-nsGolkZFQsDrQPG+xcNvtyY9ZWuY/0I3/M+spxAVJJc=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "requires = ['setuptools>=65.4.1', 'wheel', 'Cython>=3.0.2', 'versioningit']" "requires = ['setuptools>=65.4.1']" \

Sure, I minimised it to just Cython and versiongit.
