From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.funsor: 0.4.6 -> 0.4.7
Date: Tue, 23 Jun 2026 10:02:17 +0000
Message-ID: <515990.rc3458772532@nixpkgs.nixlore.dev>
In-Reply-To: <515990.patch.0efd6a129add@nixpkgs.nixlore.dev>
References: <515990@nixpkgs.nixlore.dev> <515990.patch.0efd6a129add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515990#discussion_r3458772532
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -96,15 +89,15 @@ buildPythonPackage rec {
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      # Failures related to JIT
>      # RuntimeError: required keyword attribute 'Subgraph' has the wrong type
> -    "test_local_param_ok"
> -    "test_plate_ok"
> +    # "test_local_param_ok"

remove ?
