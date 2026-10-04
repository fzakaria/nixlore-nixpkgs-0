From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeDash: check using dash -n
Date: Sun, 04 Oct 2026 02:06:57 +0000
Message-ID: <569694.c5975639142@nixpkgs.nixlore.dev>
In-Reply-To: <569694@nixpkgs.nixlore.dev>
References: <569694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569694#issuecomment-5975639142
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In many cases `writeDash` should be the preferred script writer for simple, POSIX-compliant  stuff since it has some of the fastest startup & execution time. As such, I wouldn’t be surprised to see it popping up here & there all over.

I only just yesterday found out this writer existed sadly or I would have been a) been using it longer b) not maintained my own `writeDashScript` in many occasions. The last bit I’d need is `runLocalDashCommand` that doesn’t include all of `stdenv` (which ships a `bash`), so either I am missing it, or it’s a story for another day.
