From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Thu, 28 Aug 2025 17:12:14 +0000
Message-ID: <427615.rc2308032058@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2308004977@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2308004977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2308032058
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "dict-gcide";
> +  name = pname;
> +  dbName = pname;
> +
> +  sourceRoot = "./${pname}";
> +  srcs = [
> +    (fetchurl {
> +      url = "https://deb.debian.org/debian/pool/main/d/${pname}/${pname}_${_debver}.tar.xz";

Oof good catch!...  I'll have that fixed too _soon™_

> ~~Side note; as I don't wanna clobber the diff you're currently reviewing I'll be awaiting a clear signal from ya before I force-push/squash changes; I.E. please do let me know when it's okay to push~~
>
> Edit: looks like sufficient time has passed, so I'm going to push requested changes!
