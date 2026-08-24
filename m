From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Mon, 24 Aug 2026 05:34:14 +0000
Message-ID: <501444.rc3840921545@nixpkgs.nixlore.dev>
In-Reply-To: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3840921545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reusables/default.nix b/pkgs/development/python-modules/reusables/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pytestCheckHook
> +    rarfile
> +    # rarfile has no built-in extractor and expects unrar/unar/bsdtar/7z on
> +    # PATH; unar is free and, unlike bsdtar, extracts the test fixture without
> +    # CRC errors
> +    unar
> +  ];
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
