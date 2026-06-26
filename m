From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.darabonba-core: init at 1.0.7
Date: Fri, 26 Jun 2026 03:12:56 +0000
Message-ID: <535438.rc3478917708@nixpkgs.nixlore.dev>
In-Reply-To: <535438.patch.ba59ca8b4063@nixpkgs.nixlore.dev>
References: <535438@nixpkgs.nixlore.dev> <535438.patch.ba59ca8b4063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535438#discussion_r3478917708
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    alibabacloud-tea
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "Tea" ];
> +
> +  # Module has no tests
> +  doCheck = false;

tests here? https://github.com/aliyun/tea-python/tree/master/tests
