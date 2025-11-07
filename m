From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Fri, 07 Nov 2025 18:12:08 +0000
Message-ID: <458867.c3504058475@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3504058475
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a hotfix, but I don't see reverting #442965 being much more work either. In any case, we should get rid of the toolchain patches sooner or later imo, which is why I'd prefer a revert.

It was part of a larger series, reverting would leave `buildGoModule` checking for the removed `pie` flag.

- #439314
- #442965
  - hotfix #449995
- #442510 
- #449771
