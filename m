From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Fri, 27 Mar 2026 16:08:18 +0000
Message-ID: <499230.rc3001872083@nixpkgs.nixlore.dev>
In-Reply-To: <499230.r4022145021@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.r4022145021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3001872083
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdudaemon/default.nix b/pkgs/development/python-modules/pdudaemon/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      url = "https://github.com/pdudaemon/pdudaemon/commit/0feebb370910f48f6ded80f063a0915b9a803915.patch";
> +      sha256 = "sha256-CGi3WQ3KNx7KN/wY0iHpkGP0SgfQ5eRWuAzysNH/edM=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/pdudaemon/pdudaemon/commit/46270a5c1ac05efb52bfac98ada60932618e68a1.patch";
> +      sha256 = "sha256-xh1oJM1SanPmoxNj9Ua8C23ctsiVKI41pcSjb9EAm8w=";
> +    })
> +  ];

```suggestion
```

Please bump to 1.1.1, then you can remove these patches.
