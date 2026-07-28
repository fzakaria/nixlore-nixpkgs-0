From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Tue, 28 Jul 2026 19:11:36 +0000
Message-ID: <546761.c5108595784@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#issuecomment-5108595784
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't propagate versioned attrs. Use overrideScope instead.

`overrideScope` on `pypkgs` triggers rebuilds of unrelated packages (skia-pathops, watchdog, werkzeug, httpbin, pytest-httpbin...), and some fail on their own flaky/unrelated tests, not on anything related to setuptools.

Happy to try a narrower approach if you can point me to one.
