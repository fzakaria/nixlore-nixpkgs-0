From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/qemu-common.nix: pin qemu machine to virt-11.0 on darwin
Date: Sat, 29 Aug 2026 02:00:45 +0000
Message-ID: <555928.c5459662324@nixpkgs.nixlore.dev>
In-Reply-To: <555928@nixpkgs.nixlore.dev>
References: <555928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555928#issuecomment-5459662324
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unbreaks nixos tests on darwin, as well as darwin.linux-builder failing to start (confirmed live it's also broken without this fix).
