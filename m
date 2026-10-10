From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gravit: drop
Date: Sat, 10 Oct 2026 18:55:53 +0000
Message-ID: <571717.c6101037499@nixpkgs.nixlore.dev>
In-Reply-To: <571717@nixpkgs.nixlore.dev>
References: <571717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571717#issuecomment-6101037499
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream has been archived for >4 years; this package should probably be dropped instead of updated

Just saw your comment. I've already made two patch files which fix the two issues raised by @khaneliman. The app seems to run fine, and I do see objects being drawn now.

Edit: upon further investigation, there is another bug, presumably a float being used instead of an integer at `functions.lua:53`. Should I fix or should we drop, though?
