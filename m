From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.multicore-magic-dscheck:_init;_oc?= =?utf-8?q?amlPackages.saturn:_0.5.0_=E2=86=92_1.0.0?=
Date: Fri, 22 Aug 2025 16:37:00 +0000
Message-ID: <435860.rc2294185936@nixpkgs.nixlore.dev>
In-Reply-To: <435860.patch.00936c62961a@nixpkgs.nixlore.dev>
References: <435860@nixpkgs.nixlore.dev> <435860.patch.00936c62961a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435860#discussion_r2294185936
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/multicore-magic/dscheck.nix b/pkgs/development/ocaml-modules/multicore-magic/dscheck.nix
> @@ -0,0 +1,21 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "multicore-magic-dscheck";
> +
> +  propagatedBuildInputs = [
> +    dscheck
> +    multicore-magic

```suggestion
```

This does not seem to be needed.
