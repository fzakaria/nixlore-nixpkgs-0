From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Sat, 16 Aug 2025 12:34:54 +0000
Message-ID: <433755.rc2280415554@nixpkgs.nixlore.dev>
In-Reply-To: <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2280415554
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    chafa
> +  ];
> +
> +  meta = {
> +    description = "Terminal user interface for search and watching YouTube videos using mpv and chafa";
> +    homepage = "https://github.com/KrishnaSSh/GopherTube";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ spreetin ];

```suggestion
    maintainers = with lib.maintainers; [
      spreetin
      yiyu
    ];
```

Would you mind adding me as a maintainer?  I'm very interested.
