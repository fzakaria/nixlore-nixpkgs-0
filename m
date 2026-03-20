From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Fri, 20 Mar 2026 21:43:22 +0000
Message-ID: <501771.c4101109348@nixpkgs.nixlore.dev>
In-Reply-To: <501771@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#issuecomment-4101109348
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to clarify which licence to use. I wrote @Print3M (the owner of the original repo) and @mrworf the more recent fork that this derivation uses.

If one of both sees this issue first (bevor the other issue or email I wrote them) here is the summery:

I'd like to package katana-usb-audio as an out-of-tree kernel module derivation in nixpkgs. Neither the original repo ([Print3M/katana-usb-audio](https://github.com/Print3M/katana-usb-audio)) nor the fork ([mrworf/katana-usb-audio](https://github.com/mrworf/katana-usb-audio)) currently includes a license file, which is required for any nixpkgs package. For a Linux kernel module, GPLv2 would be the most natural choice, but the decision is up to the authors. If both parties agree and confirm a license, I'll update this derivation accordingly and move it out of draft.
