From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: use node 24
Date: Sat, 07 Nov 2026 16:55:38 +0000
Message-ID: <582165.c6710242216@nixpkgs.nixlore.dev>
In-Reply-To: <582165@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165#issuecomment-6710242216
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally tested the latest commit for the upcoming Zotero 11, and it still has the issue with `@benrbray/prosemirror-math` on node 24+. I was always stuck on that, so thanks for finding out how to fix it. I was hoping that upstream would fix it already, but so far this didn't happen.
As such, I agree to this PR to bring the nodejs version forward.
Also thanks for fixing the sandboxed darwin build. I somehow forgot about it when I did an update.
