From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312.doc: fix builds with current Docutils and Sphinx
Date: Thu, 22 Oct 2026 14:49:11 +0000
Message-ID: <577397.c6343678876@nixpkgs.nixlore.dev>
In-Reply-To: <577397@nixpkgs.nixlore.dev>
References: <577397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577397#issuecomment-6343678876
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mweinelt, @dotlambda, and @winterqt!

I've submitted a fix for #499166 by backporting the upstream CPython documentation changes to Python 3.12, without changing the documentation dependencies globally.

Since you've maintained the Python interpreter packaging or investigated the original issue, would you be willing to review this approach?

Both python312.doc and python313.doc build successfully on x86_64-linux.

Thanks!
