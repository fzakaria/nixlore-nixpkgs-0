From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration-ng: stop removed drop-in template instances
Date: Tue, 28 Apr 2026 16:14:21 +0000
Message-ID: <512360.c4337092107@nixpkgs.nixlore.dev>
In-Reply-To: <512360@nixpkgs.nixlore.dev>
References: <512360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512360#issuecomment-4337092107
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 failure seems to be ofBorg flakiness. It runs aarch64 VMs without /dev/kvm, so they are very slow, which causes many timing issues in tests.
