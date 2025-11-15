From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-core: fix build with bcrypt 72-byte limit
Date: Sat, 15 Nov 2025 02:52:43 +0000
Message-ID: <461528.rc2529481908@nixpkgs.nixlore.dev>
In-Reply-To: <461528.patch.b0cf939c6e31@nixpkgs.nixlore.dev>
References: <461528@nixpkgs.nixlore.dev> <461528.patch.b0cf939c6e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461528#discussion_r2529481908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
> @@ -63,6 +63,10 @@ buildPythonPackage rec {
>      # Failed assertions
>      "test_bad_pinning_fingerprint_changed"
>      "test_bad_pinning_url_changed"
> +    # Bcrypt 72-byte limit exceeded

```suggestion
    # Bcrypt 72-byte limit exceeded
    # https://github.com/ProtonVPN/python-proton-core/pull/10
```
