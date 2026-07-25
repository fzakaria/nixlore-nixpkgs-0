From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sat, 25 Jul 2026 10:49:36 +0000
Message-ID: <545358.rc3650053156@nixpkgs.nixlore.dev>
In-Reply-To: <545358.patch.bf4132fb9b84@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev> <545358.patch.bf4132fb9b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#discussion_r3650053156
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpz/package.nix b/pkgs/by-name/mp/mpz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    qt6.qtmultimedia
> +    qt6.qtsvg
> +  ];
> +
> +  meta = {
> +    description = "Folder player for big local music collections";
> +    homepage = "https://github.com/olegantonyan/mpz";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
