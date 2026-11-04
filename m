From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use services.locate.output as plocate's default database
Date: Wed, 04 Nov 2026 14:31:38 +0000
Message-ID: <582728.rc4468822339@nixpkgs.nixlore.dev>
In-Reply-To: <582728.patch.728c9cce34cd@nixpkgs.nixlore.dev>
References: <582728@nixpkgs.nixlore.dev> <582728.patch.728c9cce34cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728#discussion_r4468822339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
> @@ -9,6 +9,9 @@
>    systemd,
>    liburing,
>    zstd,
> +  # Absolute path of the database that updatedb writes and plocate reads by default.
> +  # Compiled into the binaries, so it can't be changed at runtime.

```suggestion
```
