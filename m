From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Fri, 19 Dec 2025 03:22:41 +0000
Message-ID: <454489.rc2633456286@nixpkgs.nixlore.dev>
In-Reply-To: <454489.rc2633377564@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.rc2633377564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2633456286
X-GitHub-Login: Prince213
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

I didn't make changes to the linux part and so far I haven't seen it expire.

I'll also archive this just in case.
