From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] git: fix flaky t7703 on ZFS by ignoring ls -l 'total' line
Date: Thu, 30 Apr 2026 09:55:38 +0000
Message-ID: <514713.c4351464514@nixpkgs.nixlore.dev>
In-Reply-To: <514713@nixpkgs.nixlore.dev>
References: <514713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514713#issuecomment-4351464514
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done about a dozen rebuilds of `gitMinimal` on my server using zfs with and without this PR cherry-picked onto master, and it consistently solves the `t7703-repack-geometric.sh` test failures for me.
I did get some other random test failures*, but never `t7703` again.

[*] `t3920-crlf-messages.sh` twice, `t4124-apply-ws-rule.sh`, `t4200-rerere.sh` both once.
