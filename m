From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-datasets: fetch patch to fix pillow 12 compat
Date: Wed, 19 Nov 2025 10:09:34 +0000
Message-ID: <463025.rc2541355725@nixpkgs.nixlore.dev>
In-Reply-To: <463025.rc2541304405@nixpkgs.nixlore.dev>
References: <463025@nixpkgs.nixlore.dev> <463025.rc2541304405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463025#discussion_r2541355725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
> @@ -143,6 +143,16 @@ buildPythonPackage rec {
>      # RuntimeError: Unable to pickle fn CallableWrapperDoFn...: maximum recursion depth exceeded
>      # https://github.com/tensorflow/datasets/issues/11055
>      "test_download_and_prepare_as_dataset"
> +
> +    # TypeError: Cannot handle this data type: (1, 1, 4), <u2

Usually I do it, but lately there were so many broken packages to deal with that I wanted to iterate slightly faster.
But anyway, I reported the issue upstream and added a comment in the file.
