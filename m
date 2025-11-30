From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gbinder-python: 1.1.2 -> 1.3.0, waydroid: 1.5.4 -> 1.6.0, nixos/waydroid: fix systemd service
Date: Sun, 30 Nov 2025 08:58:06 +0000
Message-ID: <466506.rc2573522430@nixpkgs.nixlore.dev>
In-Reply-To: <466506.patch.ff19330fdb2d@nixpkgs.nixlore.dev>
References: <466506@nixpkgs.nixlore.dev> <466506.patch.ff19330fdb2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466506#discussion_r2573522430
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix

```suggestion
"PREFIX=${placeholder "out"}"
"USE_SYSTEMD=0"
"SYSCONFDIR=${placeholder "out"}/etc"
```

Not sure why but this is preferred.
