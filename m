From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd: remove packages and modules
Date: Fri, 12 Sep 2025 01:16:06 +0000
Message-ID: <441370.rc2342708339@nixpkgs.nixlore.dev>
In-Reply-To: <441370.patch.ec17e680af31@nixpkgs.nixlore.dev>
References: <441370@nixpkgs.nixlore.dev> <441370.patch.ec17e680af31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441370#discussion_r2342708339
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -1,283 +0,0 @@
> -# Systemd services for lxd.

The removed modules should be added to `rename.nix`.
