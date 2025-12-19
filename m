From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Fri, 19 Dec 2025 02:40:00 +0000
Message-ID: <454489.rc2633377564@nixpkgs.nixlore.dev>
In-Reply-To: <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.patch.d09af296e4ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2633377564
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/linux.nix b/pkgs/by-name/qq/qqmusic/linux.nix
> @@ -0,0 +1,131 @@
> [...]
> +  xorg,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  inherit meta pname;
> +
> +  version = "1.1.8";
> +  src = fetchurl {
> +    url = "https://c.y.qq.com/cgi-bin/file_redirect.fcg?bid=dldir&file=ecosfile_plink%2Fmusic_clntupate%2Flinux%2Fother%2Fqqmusic_${finalAttrs.version}_amd64.deb&sign=1-d1ca4d5c5a8369b26af88e881ba3ac544066a899dcaea29778b35c9f648e6fee-68cb7c1c";

I have a small question that why does the linux part not follow darwin using webarchive url if the upstream is unstable?
