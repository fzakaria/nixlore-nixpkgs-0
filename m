From: "richardfergie" <richardfergie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.tensorflow-probability: fix bazel build
Date: Fri, 14 Nov 2025 18:54:23 +0000
Message-ID: <460493.rc2528583519@nixpkgs.nixlore.dev>
In-Reply-To: <460493.rc2525621205@nixpkgs.nixlore.dev>
References: <460493@nixpkgs.nixlore.dev> <460493.rc2525621205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460493#discussion_r2528583519
X-GitHub-Login: richardfergie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -147,6 +174,6 @@ buildPythonPackage {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
>      # Needs update for Bazel 7.
> -    broken = true;
> +    broken = false;

Remove the whole `broken` attribute or leave it as `broken = true;`?
