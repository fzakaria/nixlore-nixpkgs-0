From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Fri, 31 Oct 2025 17:02:33 +0000
Message-ID: <439965.c3474026360@nixpkgs.nixlore.dev>
In-Reply-To: <439965@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#issuecomment-3474026360
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DisguisedPigeon Great, thanks. Can you rebase and squash everything into one or two commits on top of master, rather than having the merge and fixup commits? And the commit message should be something like `nixos/swap: Check for directory existence`. See: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
