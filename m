From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tclPackages_9_0.expect: init at 5.45.4
Date: Thu, 19 Feb 2026 00:11:47 +0000
Message-ID: <490930.c3923940728@nixpkgs.nixlore.dev>
In-Reply-To: <490930@nixpkgs.nixlore.dev>
References: <490930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490930#issuecomment-3923940728
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz 

During more testing, I found a bug, which I've now corrected.

However this got me worried, so I've added a 126 more tests, which did uncover more issues.  These are now corrected.

The tests do try to focus on 32 v 64 bit changes.
