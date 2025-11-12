From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mod=5Fdnssd:_fix_dead_Launchpad_patch_URL_?= =?utf-8?q?=E2=86=92_use_Debian_source_URL?=
Date: Wed, 12 Nov 2025 06:36:45 +0000
Message-ID: <460290.rc2517077506@nixpkgs.nixlore.dev>
In-Reply-To: <460290.patch.5103f8e372bd@nixpkgs.nixlore.dev>
References: <460290@nixpkgs.nixlore.dev> <460290.patch.5103f8e372bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460290#discussion_r2517077506
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
> @@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/10/debian/patches/port-for-apache2.4.patch";
> -      sha256 = "1hgcxwy1q8fsxfqyg95w8m45zbvxzskf1jxd87ljj57l7x1wwp4r";
> +      url = "https://sources.debian.org/data/main/m/mod-dnssd/0.6-5/debian/patches/port-for-apache2.4.patch";
> +      sha256 = "jWWzZDpZdveXlLpo7pN0tMQZkjYUbpz/DRjm6T6pCzY=";

```suggestion
      hash = "sha256-jWWzZDpZdveXlLpo7pN0tMQZkjYUbpz/DRjm6T6pCzY=";
```

`sha256` is outdated and this is just a tiny fix to make it work more nicely with modern standards. Aside from this, good to merge!
