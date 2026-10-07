From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Wed, 07 Oct 2026 18:10:24 +0000
Message-ID: <559244.c6043939016@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-6043939016
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, is the removal of `0003-add-rootprefix-to-lookup-dir-paths.patch` going to mess with this?

https://github.com/NixOS/nixpkgs/blob/1fb786117ac2bec70a822a95b3f97c8e159bb876/nixos/modules/system/boot/networkd.nix#L4298-L4300
