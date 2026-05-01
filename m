From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envio: 0.6.1 -> 0.7.0; add nix-update-script
Date: Fri, 01 May 2026 11:05:03 +0000
Message-ID: <514162.c4359003682@nixpkgs.nixlore.dev>
In-Reply-To: <514162@nixpkgs.nixlore.dev>
References: <514162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514162#issuecomment-4359003682
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is currently failing for me:
```
The system library `dbus-1` required by crate `libdbus-sys` was not found.
The file `dbus-1.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
PKG_CONFIG_PATH contains the following:
     - /nix/store/f0ih359x4vs8ib5vkiy4k6lx10648lvp-libgpg-error-1.59-dev/lib/pkgconfig
     - /nix/store/ipwaajj0lrh7b935nnafkzxzmn9mg7jy-gpgme-2.0.1-dev/lib/pkgconfig
     - /nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/lib/pkgconfig
     - /nix/store/3yl2s5r3yph88imzbgbdrh8pbs9rcjcs-zlib-1.3.2-dev/share/pkgconfig
     - /nix/store/lg8kfrcxy4bcwnlwbfn6x3s48k4aawba-libffi-3.5.2-dev/lib/pkgconfig
     - /nix/store/7cpqmx12hkkjd6pz83wpzx5xr6lgcvzx-libassuan-3.0.2-dev/lib/pkgconfig
```
