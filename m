From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.22 -> 1.12.23
Date: Sat, 28 Feb 2026 03:18:58 +0000
Message-ID: <494819.c3976228718@nixpkgs.nixlore.dev>
In-Reply-To: <494819@nixpkgs.nixlore.dev>
References: <494819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494819#issuecomment-3976228718
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit with 1.12.21 is 53f552714730c4fe60a34abb85953410c450bd7a, and when I manually updated sing-box to 1.12.23 on top of that the test works.  So I think there's a regression in Nixpkgs.

I'll do bisecting now.  In the meantime this PR can be merged as the commit itself is fine.
