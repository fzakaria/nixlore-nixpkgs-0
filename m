From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 01:05:19 +0000
Message-ID: <600096.rc4866047230@nixpkgs.nixlore.dev>
In-Reply-To: <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4866047230
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210010519.kCd4yts0oT6RwPOFK8MMttu8c_T_Fck_wWIzkRfrpfY@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  meta = {
> +    description = "Cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2";
> +    homepage = "https://github.com/duhubz/zzt-rust";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ duhubz ];
> +    mainProgram = "zzt-rust";
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```

This will allow it to build on macOS.
