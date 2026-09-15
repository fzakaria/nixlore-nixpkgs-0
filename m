From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Tue, 15 Sep 2026 01:49:31 +0000
Message-ID: <562444.c5673444442@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5673444442
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you run the tests on a macOS machine, you also need a “remote” builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [nix.linux-builder.enable](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.

FWIW this is true and not contradictory: you need a _builder_ to _build_ test VMs, but then you _run_ the result _natively_ on a local Darwin machine. That said, the wording can probably be more tight. I'll look into it.
