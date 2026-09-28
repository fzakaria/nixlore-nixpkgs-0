From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: Mark available on darwin
Date: Mon, 28 Sep 2026 19:08:00 +0000
Message-ID: <567092.rc4126034632@nixpkgs.nixlore.dev>
In-Reply-To: <567092.patch.f85b710fc4ca@nixpkgs.nixlore.dev>
References: <567092@nixpkgs.nixlore.dev> <567092.patch.f85b710fc4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567092#discussion_r4126034632
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -59,6 +59,6 @@ stdenv.mkDerivation {
>      homepage = "https://codeberg.org/ngn/k";
>      license = lib.licenses.agpl3Only;
>      maintainers = [ lib.maintainers.sternenseemann ];
> -    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
> +    platforms = lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.darwin;

What about `lib.platforms.unix`
