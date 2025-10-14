From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Tue, 14 Oct 2025 23:43:57 +0000
Message-ID: <452097.rc2430757875@nixpkgs.nixlore.dev>
In-Reply-To: <452097.patch.918f43485be1@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.patch.918f43485be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2430757875
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -D fireminipro $out/bin/fireminipro
> +  '';
> +
> +  meta = {
> +    description = "A modern, cross-platform graphical front-end for the Minipro programmer software";

```suggestion
    description = "Modern cross-platform graphical front-end for the Minipro programmer software";
```
