From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma: 3.19.0 -> 3.20.1
Date: Fri, 06 Nov 2026 08:49:32 +0000
Message-ID: <551332.c6680977080@nixpkgs.nixlore.dev>
In-Reply-To: <551332@nixpkgs.nixlore.dev>
References: <551332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551332#issuecomment-6680977080
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I backported this change manually to my NixOS config and it seems that at least for me it contains a bug where I can no longer prune my database, so maybe we should skip 3.20.1 unless it contains important security fixes?~

~I have also updated an upstream ticket but that is a bug that kind of annoys me: https://akkoma.dev/AkkomaGang/akkoma/issues/1169~

Status update: Tuning my Postgres solved it for me, it was a mistake on my end.
