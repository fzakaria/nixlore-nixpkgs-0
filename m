From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: prevent Xvfb reset during tests
Date: Thu, 24 Sep 2026 22:08:12 +0000
Message-ID: <566623.c5823039946@nixpkgs.nixlore.dev>
In-Reply-To: <566623@nixpkgs.nixlore.dev>
References: <566623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566623#issuecomment-5823039946
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of this change? What problem does it solve? I feel like I'm missing context / an explanation.

> This also carries the existing downstream GTKSourceView 4 overlay into upstream.

I have no idea what that's supposed to mean. What overlay?

> The initial draft placed a comment inside GTKSourceView 5's continued `env` command. That prevented `XDG_DATA_DIRS` and `GTK_A11Y` from reaching the tests and caused failures. The follow-up commit moves the comment above `env`; the final PR head passes both test suites.

So you created a problem and then solved it? I don't get it. At the very least, the commit that breaks the build should not be part of this PR.
