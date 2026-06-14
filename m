From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Sun, 14 Jun 2026 02:56:46 +0000
Message-ID: <519111.c4700515038@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4700515038
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing the context from Crossover.

I believe DXMT can be (or will soon be able to be) built for ARM as it supports building ["natively"](https://github.com/3Shain/dxmt/blob/main/docs/DEVELOPMENT.md#native-build) for aarch64-darwin (to the best of my understanding that means it doesn't emit a Windows DLL at all but simply implements the DX API entirely on the macOS side of things so not quite the same thing, but that leads me to believe an aarch64-darwin non-native build is not out of the question).
The developer of DXMT works for CodeWeavers so I assume they're well aware of the current situation and that they have a plan for transitioning to FEX (or whatever they end up using for x86 translation).

That having been said, I'm fine with just keeping this derivation in my personal overlay instead of merging it into nixpkgs, especially since it seems there's not much demand for this package.
If there's interest anyone has my permission to reopen this PR or rebase my changes, but as it stands this sounds like it will increase maintenance burden for little tangible benefit.
