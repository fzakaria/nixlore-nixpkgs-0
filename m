From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Thu, 13 Aug 2026 16:07:37 +0000
Message-ID: <546811.rc3777019847@nixpkgs.nixlore.dev>
In-Reply-To: <546811.patch.7804f89a4585@nixpkgs.nixlore.dev>
References: <546811@nixpkgs.nixlore.dev> <546811.patch.7804f89a4585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546811#discussion_r3777019847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
> @@ -1,33 +1,89 @@
> [...]
> +
> +    sourceRoot = "${src.name}/js";
> +
> +    # no hashes are missing
> +    missingHashes = writeText "missing-hashes.json" /* json */ ''
> +      {}
> +    '';
> +

```suggestion
```

that should work
