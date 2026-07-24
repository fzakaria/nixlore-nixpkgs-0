From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scamper: init at scamper-cvs-20260713
Date: Fri, 24 Jul 2026 03:34:32 +0000
Message-ID: <541818.rc3642755350@nixpkgs.nixlore.dev>
In-Reply-To: <541818.patch.5a368e69480f@nixpkgs.nixlore.dev>
References: <541818@nixpkgs.nixlore.dev> <541818.patch.5a368e69480f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541818#discussion_r3642755350
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scamper/package.nix b/pkgs/by-name/sc/scamper/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    libtool
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "scamper --version";

```suggestion
    command = "scamper -v";
```
