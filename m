From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 04:34:25 +0000
Message-ID: <555814.c5473768032@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5473768032
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied all review items: `t3code/package.nix` removed in favor of `warnAlias` in `pkgs/top-level/aliases.nix` pointing at `t3code-desktop` (per your suggestion); `enableDesktop ? false` is now the unwrapped default with the desktop package passing `true` explicitly; and all the flagged comments are gone. Rebased onto master (picked up the 0.0.34 bump from #556674).
