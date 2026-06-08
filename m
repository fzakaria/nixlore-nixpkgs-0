From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Mon, 08 Jun 2026 11:05:16 +0000
Message-ID: <520694.rc3372688776@nixpkgs.nixlore.dev>
In-Reply-To: <520694.rc3369099713@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev> <520694.rc3369099713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694#discussion_r3372688776
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix
> @@ -1,33 +1,33 @@
> [...]
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [ jinja2 ];
> -
> -  # Tests are not shipped with PyPi and source is not tagged
> -  doCheck = false;

Done — added `pytestCheckHook`. The tagged GitLab source ships the test suite, so all 38 tests now run and pass during the build.
