From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Thu, 25 Jun 2026 08:26:22 +0000
Message-ID: <512771.c4797285224@nixpkgs.nixlore.dev>
In-Reply-To: <512771@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#issuecomment-4797285224
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right, this wasn't about need, rather about consistency and convenience.

Not sure I see the convenience part, but I think it's fine to not expose things that don't make sense. That's what the whole Machine/QemuMachine/NspawnMachine from @kmein was for IMHO.

> was interactive mode not the more common use-case here in the first place?

I'm afraid I don't follow?
Like, at the end of the day these tests are meant to be built by Nix and I'd say it's pretty weird to have methods exposed like wait_for_* that are clearly for writing tests (as that's the case for the QEMU counterpart), but it just doesn't work for nspawn containers.
