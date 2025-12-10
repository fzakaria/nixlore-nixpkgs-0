From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: init at 0.1
Date: Wed, 10 Dec 2025 19:40:17 +0000
Message-ID: <469669.rc2607986385@nixpkgs.nixlore.dev>
In-Reply-To: <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
References: <469669@nixpkgs.nixlore.dev> <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469669#discussion_r2607986385
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/fsnav
> +  '';
> +
> +  meta = {
> +    description = "3D filesystem navigator inspired by SGI FSN";
> +    homepage = "https://github.com/jtsiomb/fsnav";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
please pay attention to license notices: https://github.com/jtsiomb/fsnav#license
