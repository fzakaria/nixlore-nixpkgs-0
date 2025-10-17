From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.dns:_10.1.0_=E2=86=92_10.2.1?=
Date: Fri, 17 Oct 2025 16:56:02 +0000
Message-ID: <452823.rc2440612917@nixpkgs.nixlore.dev>
In-Reply-To: <452823.patch.33cf42eaca05@nixpkgs.nixlore.dev>
References: <452823@nixpkgs.nixlore.dev> <452823.patch.33cf42eaca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452823#discussion_r2440612917
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
> @@ -16,15 +16,15 @@
>    ohex,
>  }:
>  
> -buildDunePackage rec {
> +buildDunePackage (finalAttls: {

```suggestion
buildDunePackage (finalAttrs: {
```

typed too fast maybe 🤣

and 2 more below
