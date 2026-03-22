From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Sun, 22 Mar 2026 21:50:52 +0000
Message-ID: <502230.rc2972144493@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.faa5144a470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2972144493
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motioneye/package.nix b/pkgs/by-name/mo/motioneye/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pycurl
> +    tornado
> +  ];
> +
> +  pythonImportsCheck = [
> +    "motioneye"
> +  ];
> +

could you also run the tests?

https://github.com/motioneye-project/motioneye/tree/main/tests
