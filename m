From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: security issues < 1.28.5 (backport needed)
Date: Thu, 15 Oct 2026 15:59:36 +0000
Message-ID: <574311.c6196428027@nixpkgs.nixlore.dev>
In-Reply-To: <574311@nixpkgs.nixlore.dev>
References: <574311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574311#issuecomment-6196428027
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify a bit, I adopted maintenance of GStreamer this summer, but haven't had the time to backport updates to stable (since the initial update backlog was quite large and time intensive).

While I intend to start backporting updates starting with the 26.11 release (when master and release share recent 1.28.x versions), I am not planning to do any backports for 26.05 myself, so these issues are essentially WONTFIX unless someone else intends to look into backports. I'll happily review any backport PRs though.

(cc @GrimmTheShrimp, but you're probably aware of this already)
