From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.tensorflow-probability: fix bazel build
Date: Sat, 15 Nov 2025 01:09:41 +0000
Message-ID: <460493.rc2529355469@nixpkgs.nixlore.dev>
In-Reply-To: <460493.rc2525621205@nixpkgs.nixlore.dev>
References: <460493@nixpkgs.nixlore.dev> <460493.rc2525621205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460493#discussion_r2529355469
X-GitHub-Login: Aleksanaa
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

Remove `broken = false`
