From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{initrd-secrets-changing,pulseaudio}: mark broken on aarch64-linux
Date: Mon, 02 Mar 2026 15:12:45 +0000
Message-ID: <495326.c3984993175@nixpkgs.nixlore.dev>
In-Reply-To: <495326@nixpkgs.nixlore.dev>
References: <495326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495326#issuecomment-3984993175
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. In terms of the pulseaudio tests, ideally we'd disable all tests that use the `-vga virtio` qemu option on aarch64-linux, where it's not available. This also affects the systemd-initrd-luks-unl0kr tests (https://hydra.nixos.org/job/nixos/unstable/nixos.tests.systemd-initrd-luks-unl0kr.aarch64-linux)
