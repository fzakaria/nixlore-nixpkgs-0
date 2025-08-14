From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kylin-virtual-keyboard: init at 4.20.1.0
Date: Thu, 14 Aug 2025 07:07:07 +0000
Message-ID: <432767.rc2275679692@nixpkgs.nixlore.dev>
In-Reply-To: <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
References: <432767@nixpkgs.nixlore.dev> <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432767#discussion_r2275679692
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Kylin Virtual Keyboard - a modern on-screen keyboard for Linux";
> +    homepage = "https://gitee.com/openkylin/kylin-virtual-keyboard";
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ dingdang66686 ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Modern on-screen keyboard for Linux";
    homepage = "https://gitee.com/openkylin/kylin-virtual-keyboard";
    license = lib.licenses.lgpl3;
    maintainers = with lib.maintainers; [ dingdang66686 ];
    platforms = lib.platforms.linux;
  };
```

Don't use `with lib;`

Cleanup
