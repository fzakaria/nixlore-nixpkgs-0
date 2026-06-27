From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 06:58:51 +0000
Message-ID: <535825.rc3485501679@nixpkgs.nixlore.dev>
In-Reply-To: <535825.patch.6f20c42cefe9@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev> <535825.patch.6f20c42cefe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#discussion_r3485501679
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix

This changes the semantics a little bit, but I think for the better.
