From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justx: init at 0.5.2
Date: Tue, 17 Mar 2026 20:49:36 +0000
Message-ID: <500202.rc2949491635@nixpkgs.nixlore.dev>
In-Reply-To: <500202.rc2937490667@nixpkgs.nixlore.dev>
References: <500202@nixpkgs.nixlore.dev> <500202.rc2937490667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500202#discussion_r2949491635
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justx/package.nix b/pkgs/by-name/ju/justx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-H526APmYobuPmN/mq0/ma0VNgwMuFUZRsodhtB2D2Jo=";
> +  };
> +
> +  # TODO: remove once version in nixpkgs matches version constraint
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "rich>=14.3.3" "rich==${python3Packages.rich.version}"
> +  '';

Neat I did not know about `pythonRelaxDeps`
