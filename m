From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comby: 1.8.1 -> 1.8.1-unstable-2026-06-08
Date: Wed, 21 Oct 2026 10:01:36 +0000
Message-ID: <573092.rc4335472084@nixpkgs.nixlore.dev>
In-Reply-To: <573092.patch.5fa281ee6a85@nixpkgs.nixlore.dev>
References: <573092@nixpkgs.nixlore.dev> <573092.patch.5fa281ee6a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573092#discussion_r4335472084
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -9,45 +9,37 @@
> [...]
> -    ocamlPackages.buildDunePackage rec {
> -      inherit pname preBuild;
> -      version = "1.8.1";
> +    ocamlPackages.buildDunePackage {
> +      inherit pname preConfigure;
> +      version = "1.8.1-unstable-2026-06-08";
>        duneVersion = "3";
>        minimalOCamlVersion = "4.08.1";

```suggestion
```

You may want to drop these redundant lines.
