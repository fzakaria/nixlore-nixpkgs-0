From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.writers: replace semver with katex in writeJS* tests
Date: Mon, 02 Mar 2026 15:09:58 +0000
Message-ID: <495566.r3876810116@nixpkgs.nixlore.dev>
In-Reply-To: <495566@nixpkgs.nixlore.dev>
References: <495566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495566#pullrequestreview-3876810116
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both tests pass on `x86_64-linux`
- Verified that both tests don't pass when passing invalid LaTeX to `renderToString`
- Verified that the `instanceof katex.ParseError` check is exhaustive according to the [docs](https://katex.org/docs/error)

Reviewed-by: thunze <thunze@users.noreply.github.com>
