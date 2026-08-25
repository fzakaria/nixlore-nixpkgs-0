From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.kapla: init at 0.4.0
Date: Tue, 25 Aug 2026 11:25:55 +0000
Message-ID: <556069.rc3852481345@nixpkgs.nixlore.dev>
In-Reply-To: <556069.patch.960f7afba874@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev> <556069.patch.960f7afba874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069#discussion_r3852481345
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/base32/default.nix b/pkgs/development/ocaml-modules/base32/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildDunePackage,
> +  fetchFromCodeberg,
> +  alcotest,
> +  qcheck,
> +  qcheck-alcotest,
> +}:

```suggestion
}:

```

usually my preference is to add a space here ;)
