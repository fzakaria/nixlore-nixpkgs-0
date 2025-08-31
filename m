From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 02:42:59 +0000
Message-ID: <438728.r3171305562@nixpkgs.nixlore.dev>
In-Reply-To: <438728@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#pullrequestreview-3171305562
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm on board with something like this to avoid full rebuilds for simply adding external programs to `$PATH` (and it's something I've actually been putting off for a while...😆), but the current implementation has a good few problems I think we need to sort out
