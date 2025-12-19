From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 19 Dec 2025 17:57:13 +0000
Message-ID: <470084.rc2635865123@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2635865123
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +        libical
> +        glib.out
> +        libsoup_3
> +        json-glib
> +        gobject-introspection
> +      ]
> +    else
> +      null;

```suggestion
    lib.makeSearchPath "lib/girepository-1.0" [
      evolution-data-server
      libical
      glib.out
      libsoup_3
      json-glib
      gobject-introspection
    ];
```
