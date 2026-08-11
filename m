From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 11 Aug 2026 10:41:19 +0000
Message-ID: <547607.rc3757217733@nixpkgs.nixlore.dev>
In-Reply-To: <547607.patch.254d9718be36@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev> <547607.patch.254d9718be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#discussion_r3757217733
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-crontab/default.nix b/pkgs/development/python-modules/parse-crontab/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-+A4BtPByGXY6mGn5Jt0XFHJ455ZakoCJvKbT3ICuRtU=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  # sdist does not ship tests
> +  doCheck = false;

the GH repo has tags, why not fetchFromGitHub & get the tests? 🙂
