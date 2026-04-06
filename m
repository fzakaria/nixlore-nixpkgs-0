From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.great-tables: cleanup, skip failing test
Date: Mon, 06 Apr 2026 23:50:14 +0000
Message-ID: <507420.rc3042214873@nixpkgs.nixlore.dev>
In-Reply-To: <507420.patch.3ddf18ca4ecf@nixpkgs.nixlore.dev>
References: <507420@nixpkgs.nixlore.dev> <507420.patch.3ddf18ca4ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507420#discussion_r3042214873
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
> @@ -83,6 +83,9 @@ buildPythonPackage rec {
>      "test_save_custom_webdriver"
>      "test_save_image_file"
>      "test_save_non_png"
> +
> +    # AssertionError: assert [- snapshot] == [+ received]

Add a link to https://github.com/posit-dev/great-tables/issues/826
