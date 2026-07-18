From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 22:35:19 +0000
Message-ID: <543239.rc3609320236@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609162972@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609162972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609320236
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  prePatch = ''
> +    patch -d "$cargoDepsCopy/source-registry-0/latexml_engine-0.5.0" -p1 < "${./dumps-in-share.patch}"
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    texliveBasic

Thanks for checking. I don't have a Linux machine at hand right now (being a bit lazy at the moment) so hopefully I have implemented this right.

(I have added you as co-author now.)
