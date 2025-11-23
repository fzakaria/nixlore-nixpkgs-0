From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wizard-engine:_init_at_25=CE=B2.2881?=
Date: Sun, 23 Nov 2025 03:53:41 +0000
Message-ID: <443895.rc2553752893@nixpkgs.nixlore.dev>
In-Reply-To: <443895.patch.2f6a721180a4@nixpkgs.nixlore.dev>
References: <443895@nixpkgs.nixlore.dev> <443895.patch.2f6a721180a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443895#discussion_r2553752893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virgil3/package.nix b/pkgs/by-name/vi/virgil3/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  # We put the major version number 3 in the package name instead of the version
> +  # because it also appears in the *.v3 file extension for source files, as well
> +  # as the compiler binary name v3c. Also, the version reported by the compiler
> +  # itself is "Aeneas III-9.*" which wouldn't match unless we spelled it with
> +  # Roman numerals here too, but we're not allowed to do that anyway.

```suggestion
```

not that important and we can use roman numerals.
