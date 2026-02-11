From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: unsafeDiscardReferences.out = true
Date: Wed, 11 Feb 2026 22:26:55 +0000
Message-ID: <489274.c3887569825@nixpkgs.nixlore.dev>
In-Reply-To: <489274@nixpkgs.nixlore.dev>
References: <489274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489274#issuecomment-3887569825
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should include these changes in the initrd builder behind `makeInitrd` as well

ElvishJerricco said  that systemd-initrd is expected to become the default later this year. It is painful to spend time on  something will deprecated soon.

make-initrd-ng is easy to change since the rust program does most of work, whereas [make-initrd.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/kernel/make-initrd.sh) requires touching a lot of Bash logic
