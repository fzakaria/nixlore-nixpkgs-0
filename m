From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Mon, 13 Jul 2026 17:51:56 +0000
Message-ID: <541354.c4960959254@nixpkgs.nixlore.dev>
In-Reply-To: <541354@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#issuecomment-4960959254
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly added a test, please have a look.

I tweaked the configs in a way that we don't need qemu for both archs by disabling the guestAgent, which works fine for this test.
The rest of the config assumes that the builders have binfmt OR the foreign VM stuff is already cached (which should be true in the nixpkgs build infra most of the time) plz advise if this is sensible. But as the new qemu_test derivation is in the same PR, this might fail first.
