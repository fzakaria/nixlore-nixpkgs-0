From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Mon, 15 Dec 2025 16:14:10 +0000
Message-ID: <464650.rc2620030110@nixpkgs.nixlore.dev>
In-Reply-To: <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2620030110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    glib
> +    gtk3
> +    libayatana-appindicator
> +    openssl
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

```suggestion
  postInstall = ''
```
