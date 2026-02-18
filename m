From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] calibre: apply fix for CVE-2026-25731 and CVE-2026-25635
Date: Wed, 18 Feb 2026 02:13:45 +0000
Message-ID: <490749.c3918104179@nixpkgs.nixlore.dev>
In-Reply-To: <490749@nixpkgs.nixlore.dev>
References: <490749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490749#issuecomment-3918104179
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the change log for calibre (https://calibre-ebook.com/whats-new), there seems to be a few small new features in 8.15 and 8.16.2, the two version bumps we would be porting to stable. I'm especially unsure about 8.16.2 with the new AI feature, because adding a whole new feature doesn't really sound backportable...

Looking at the actual logs, the actual problem with the fix is the pyproject file, and I've just rewritten the patch slightly to make it apply. The fixes are in #491575 if we want to go that approach
