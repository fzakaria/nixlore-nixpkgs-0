From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: fix build against boost 1.89
Date: Tue, 14 Apr 2026 17:38:56 +0000
Message-ID: <508646.rc3081334788@nixpkgs.nixlore.dev>
In-Reply-To: <508646.patch.046550192922@nixpkgs.nixlore.dev>
References: <508646@nixpkgs.nixlore.dev> <508646.patch.046550192922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508646#discussion_r3081334788
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnss-sdr/package.nix b/pkgs/by-name/gn/gnss-sdr/package.nix
> @@ -38,6 +39,10 @@ gnuradio.pkgs.mkDerivation rec {
>      # cpu_features which is bundled in the source. NOTE: Perhaps this patch
>      # should be sent upstream.
>      ./fix_libcpu_features_install_path.patch
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/g/gnss-sdr/0.0.20-2/debian/patches/boost1.90.diff";
> +      hash = "sha256-JGrXCwpRxLo59cqpby2y+ABeR+HjhvfWj7uBN+jhJHY=";

```suggestion
      hash = "sha256-IeLV0DIVzw+Nix9RmrqrbGDEjquvSws114UsdYphV58=";
```
