From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation: remove hard-coded virtio-gpu-pci device from aarch machines
Date: Tue, 02 Jun 2026 08:19:24 +0000
Message-ID: <517012.c4600156534@nixpkgs.nixlore.dev>
In-Reply-To: <517012@nixpkgs.nixlore.dev>
References: <517012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517012#issuecomment-4600156534
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixosTests.login` on aarch64-linux, which is a channel blocker. Reverting.
