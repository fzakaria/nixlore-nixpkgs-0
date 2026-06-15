From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: add historic TeX mirrors to mirrors.nix
Date: Mon, 15 Jun 2026 16:47:20 +0000
Message-ID: <518480.rc3415113995@nixpkgs.nixlore.dev>
In-Reply-To: <518480.patch.77456b834919@nixpkgs.nixlore.dev>
References: <518480@nixpkgs.nixlore.dev> <518480.patch.77456b834919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518480#discussion_r3415113995
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -332,6 +332,17 @@
> [...]
> +  texhistoric = [
> +    "https://ftp.math.utah.edu/pub/tex/historic/"
> +    "https://texlive.info/historic/"
> +    "https://ftp.tu-chemnitz.de/pub/tug/historic/"
> +    "https://pi.kwarc.info/historic/"
> +    "https://mirrors.tuna.tsinghua.edu.cn/tex-historic-archive/"
> +    "https://mirror.nju.edu.cn/tex-historic/"
> +    "ftp://tug.org/texlive/historic/"

Do any of the additional mirrors actually contain tlnet? They won't be of much help, if they don't.
