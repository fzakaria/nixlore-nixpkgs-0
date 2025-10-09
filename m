From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.4.9 -> 4.6.0
Date: Thu, 09 Oct 2025 14:42:06 +0000
Message-ID: <450163.rc2417045445@nixpkgs.nixlore.dev>
In-Reply-To: <450163.patch.74b222a52875@nixpkgs.nixlore.dev>
References: <450163@nixpkgs.nixlore.dev> <450163.patch.74b222a52875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450163#discussion_r2417045445
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>      repo = "wireshark";
>      owner = "wireshark";
>      rev = "v${version}";
> -    hash = "sha256-0+uPXSNabsYNGn+4753WNoUBe9lJ2EH3i3J36lqI4Ak=";
> +    hash = "sha256-zwEpTHxluD/ODBdLvbYSMe7HMsVVBLoqFKXATgVHD/A=";

```suggestion
    hash = "sha256-XkHcVN3xCYwnS69nJ4/AT76Iaggt1GXA6JWi+IG15IM=";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/vpxh63krgf1hzlqa19n8fzf8g59g7pw8-source.drv':
         specified: sha256-zwEpTHxluD/ODBdLvbYSMe7HMsVVBLoqFKXATgVHD/A=
            got:    sha256-XkHcVN3xCYwnS69nJ4/AT76Iaggt1GXA6JWi+IG15IM=
```
