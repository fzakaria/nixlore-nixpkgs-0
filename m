From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-dect2: init at 0-unstable-2025-03-16
Date: Fri, 01 May 2026 23:01:10 +0000
Message-ID: <499864.rc3175531570@nixpkgs.nixlore.dev>
In-Reply-To: <499864.patch.b9c2225ad4b2@nixpkgs.nixlore.dev>
References: <499864@nixpkgs.nixlore.dev> <499864.patch.b9c2225ad4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499864#discussion_r3175531570
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gr-dect2/package.nix b/pkgs/by-name/gr/gr-dect2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gmpxx
> +    python3Packages.numpy
> +  ];
> +
> +  meta = {
> +    description = "Gnuradio module for real-time decoding of unencrypted DECT voice chnanels";
> +    homepage = "https://github.com/pavelyazev/gr-dect2";
> +    license = lib.licenses.lgpl3Plus;

```suggestion
    license = lib.licenses.gpl3Plus;
```
