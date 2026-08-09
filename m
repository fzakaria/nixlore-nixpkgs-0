From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 11:33:53 +0000
Message-ID: <550571.rc3743636161@nixpkgs.nixlore.dev>
In-Reply-To: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev> <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#discussion_r3743636161
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "-I${glib.dev}/include/glib-2.0"
> +    "-I${glib.out}/lib/glib-2.0/include/"
> +  ];
> +
> +  meta = {
> +    description = "Feature-rich TUI RSS reader based on the news-flash library";
> +    homepage = "https://github.com/christo-auer/eilmeldung";
> +    changelog = "https://github.com/christo-auer/eilmeldung/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/christo-auer/eilmeldung/releases/tag/${finalAttrs.src.tag}";
```
nitpick + adapted to finalAttrs
