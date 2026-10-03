From: "ayushthoren" <ayushthoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: make libraries available at runtime
Date: Sat, 03 Oct 2026 20:54:14 +0000
Message-ID: <569793.r5402692865@nixpkgs.nixlore.dev>
In-Reply-To: <569793@nixpkgs.nixlore.dev>
References: <569793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569793#pullrequestreview-5402692865
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :)

My fix from #543444 could probably be folded into this `postPatch` as well, if preferred. It would bring back the fallback logic I removed in the patch, but simply substituting the `libxkbcommon.so` path should still cause the lookup to succeed. That would also let us drop the separate patch file and `replaceVars` statement.

Reviewed-by: ayushthoren <ayushthoren@users.noreply.github.com>
