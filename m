From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skillspector,python3Packages.skillspector: init at 2.10.0
Date: Sat, 15 Aug 2026 16:01:34 +0000
Message-ID: <542554.rc3789714256@nixpkgs.nixlore.dev>
In-Reply-To: <542554.patch.dc892d22e03b@nixpkgs.nixlore.dev>
References: <542554@nixpkgs.nixlore.dev> <542554.patch.dc892d22e03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542554#discussion_r3789714256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skillspector/default.nix b/pkgs/development/python-modules/skillspector/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +    # minus un-necessary values for build/test
> +    "dev" = [
> +      pytest-asyncio
> +      # pytest-cov
> +      pytest-timeout
> +    ];
> +

We usually do not track those.
