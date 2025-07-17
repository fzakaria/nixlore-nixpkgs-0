From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Thu, 17 Jul 2025 11:59:41 +0000
Message-ID: <425929.rc2213147836@nixpkgs.nixlore.dev>
In-Reply-To: <425929.rc2211782403@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev> <425929.rc2211782403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#discussion_r2213147836
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -17,26 +17,60 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    less
> +  ];
>  
>    disabledTests = [
>      # test fails with filename normalization on zfs
>      "test_file_surrogates"

But it can't be changed once a pool is set up, so we should be forgiving here.
