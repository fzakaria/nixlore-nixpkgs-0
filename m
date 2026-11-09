From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-26.05] Revert "openssh: make patch conditional on !linkOpenssl"
Date: Mon, 09 Nov 2026 19:23:54 +0000
Message-ID: <585603.c6749249935@nixpkgs.nixlore.dev>
In-Reply-To: <585603@nixpkgs.nixlore.dev>
References: <585603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585603#issuecomment-6749249935
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really just the passthru should be sufficient. I tried it with a cherry pick to master, this seemed like staging breakage
