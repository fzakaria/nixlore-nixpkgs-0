From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Thu, 13 Nov 2025 12:48:36 +0000
Message-ID: <461163.rc2523344982@nixpkgs.nixlore.dev>
In-Reply-To: <461163.r3459583574@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.r3459583574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2523344982
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadercross/package.nix b/pkgs/by-name/sh/shadercross/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Shader translation library";
> +    homepage = " https://libsdl.org ";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ nyxonios ];
> +    platforms = lib.platforms.unix ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
`darwin` is already a part of `unix`
