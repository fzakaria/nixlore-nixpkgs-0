From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Sun, 13 Sep 2026 01:42:53 +0000
Message-ID: <556047.c5650016219@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5650016219
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handy failure is unrelated with Bun bump. PR #556911 introduced tests to handy that will always fail on Darwin with sandbox enabled or relaxed; and that PR did not check whether `handy` builds on Darwin before merge. Opened issue #562736.
