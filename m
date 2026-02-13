From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: init at 0.4.1
Date: Fri, 13 Feb 2026 14:50:39 +0000
Message-ID: <490084.rc2804606803@nixpkgs.nixlore.dev>
In-Reply-To: <490084.patch.7c1b60ffe8ce@nixpkgs.nixlore.dev>
References: <490084@nixpkgs.nixlore.dev> <490084.patch.7c1b60ffe8ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490084#discussion_r2804606803
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +  ];

```suggestion

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ dbus ];
```

NIt
