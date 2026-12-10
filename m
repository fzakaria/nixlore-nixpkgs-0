From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 00:46:39 +0000
Message-ID: <600096.rc4865901058@nixpkgs.nixlore.dev>
In-Reply-To: <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4865901058
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210004639.97sPuabs6ojAbiBwHle8K6IYUKANF8BHdcroPiJJCak@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +        libx11
> +        libxcursor
> +        libxi
> +        libxrandr
> +      ]
> +    }" "$out/bin/zzt-rust"
> +  '';
> +

```suggestion

passthru.updateScript = nix-update-script { };
```
