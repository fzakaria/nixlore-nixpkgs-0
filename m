From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.7.0
Date: Sat, 30 May 2026 14:41:22 +0000
Message-ID: <525790.r4395516609@nixpkgs.nixlore.dev>
In-Reply-To: <525790@nixpkgs.nixlore.dev>
References: <525790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525790#pullrequestreview-4395516609
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good.  I deployed to my server and everything seems to be working (including the database migrations that were broken in 1.6.2).

I'm going to backport this to 26.05 tomorrow.  I want to wait a day because I don't want to test whether backports work on release day.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
