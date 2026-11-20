From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 20 Nov 2026 02:46:25 +0000
Message-ID: <480895.c7028721338@nixpkgs.nixlore.dev>
In-Reply-To: <480895@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#issuecomment-7028721338
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. I needed litex and litedram for a LiteDRAM controller on the open Xilinx flow, and opened #590718 with both at 2026.08, adapted from your recipes here. Your two patches no longer apply to 2026.08 and only touch the SoC software build, so I left them out. Happy to fold the rest of this PR (liteeth, litepcie, litesdcard, litex-boards, the pythondata packages) into a follow-up on top of #590718, or to review yours once it's rebased, whichever you prefer.
