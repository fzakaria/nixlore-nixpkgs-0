From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-recursive-crawl: init at 0.2.3
Date: Sun, 31 Aug 2025 21:15:24 +0000
Message-ID: <439005.rc2312630308@nixpkgs.nixlore.dev>
In-Reply-To: <439005.patch.1236f2ad0b80@nixpkgs.nixlore.dev>
References: <439005@nixpkgs.nixlore.dev> <439005.patch.1236f2ad0b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439005#discussion_r2312630308
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-recursive-crawl/default.nix b/pkgs/development/python-modules/colcon-recursive-crawl/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov-stub
> +    pytest-repeat
> +    pytest-rerunfailures

Are these really needed? Can't find any references to them upstream.
