From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustlock: init at 1.0
Date: Thu, 09 Apr 2026 20:35:17 +0000
Message-ID: <508408.rc3060507410@nixpkgs.nixlore.dev>
In-Reply-To: <508408.patch.b6b3bd01a59c@nixpkgs.nixlore.dev>
References: <508408@nixpkgs.nixlore.dev> <508408.patch.b6b3bd01a59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508408#discussion_r3060507410
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlock/package.nix b/pkgs/by-name/ru/rustlock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A high-performance Wayland screen locker written in Rust";
> +    homepage = "https://github.com/JorySeverijnse/rustlock";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ JorySeverijnse ];

```suggestion
    maintainers = with lib.maintainers; [ JorySeverijnse ];
```
