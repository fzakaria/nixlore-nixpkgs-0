From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 00:10:32 +0000
Message-ID: <497946.rc2978295482@nixpkgs.nixlore.dev>
In-Reply-To: <497946.patch.84206e18a3e9@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev> <497946.patch.84206e18a3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#discussion_r2978295482
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/LeanSearchClient/default.nix b/pkgs/development/lean-modules/LeanSearchClient/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "leanprover-community";
> +    repo = "LeanSearchClient";
> +    rev = "c5d5b8fe6e5158def25cd28eb94e4141ad97c843";
> +    hash = "sha256-L2aAwn3OeRLVt/VccLdBS0ogqmIIKAwnz94PpAOhaRc=";
> +  };
> +
> +  leanPackageName = "LeanSearchClient";
> +

```suggestion

  # The default targets include LeanSearchClientTest which contacts
  # https://leansearch.net/ at build time.  Build only the library.
  buildTargets = [ "LeanSearchClient" ];
```
