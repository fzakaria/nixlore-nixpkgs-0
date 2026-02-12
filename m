From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: unsafeDiscardReferences.out = true
Date: Thu, 12 Feb 2026 05:24:16 +0000
Message-ID: <489274.c3888751685@nixpkgs.nixlore.dev>
In-Reply-To: <489274@nixpkgs.nixlore.dev>
References: <489274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489274#issuecomment-3888751685
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ElvishJerricco said that systemd-initrd is expected to become the default later this year. It is painful to spend time on something will deprecated soon.

FWIW: `makeInitrd` is not being deprecated along with scripted initrd. It is a separately useful tool. There are other use cases where being able to construct an arbitrary initrd is useful, and `makeInitrd` supporting full Nix closures is actually valuable for some.
