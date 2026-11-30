From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: don't create empty emergency.service unit
Date: Mon, 30 Nov 2026 15:58:03 +0000
Message-ID: <583386.rc4741778915@nixpkgs.nixlore.dev>
In-Reply-To: <583386.rc4729122268@nixpkgs.nixlore.dev>
References: <583386@nixpkgs.nixlore.dev> <583386.rc4729122268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583386#discussion_r4741778915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix

That is included unconditional here https://github.com/NixOS/nixpkgs/blob/ffe06494cef9ca6be22af023f9b3a8d8a79427d6/nixos/modules/system/boot/systemd/initrd.nix#L63
