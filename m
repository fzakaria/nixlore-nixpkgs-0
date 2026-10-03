From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [9/10]
Date: Sat, 03 Oct 2026 01:42:41 +0000
Message-ID: <567137.rc4171161770@nixpkgs.nixlore.dev>
In-Reply-To: <567137.rc4170158076@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev> <567137.rc4170158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137#discussion_r4171161770
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utsushi-networkscan/package.nix b/pkgs/by-name/ut/utsushi-networkscan/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    homepage = "https://support.epson.net/linux/en/imagescanv3.php";
> +    homepage = "https://gitlab.com/utsushi/imagescan";

I thought this was the new source because of the organization name + repo, but this one seems to be just a mirror, and I can't confirm this is the actual source. I will remove the homepage instead
