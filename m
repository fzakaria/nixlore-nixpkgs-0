From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: use `tr` for uppercase
Date: Fri, 27 Mar 2026 19:01:21 +0000
Message-ID: <495212.r4023105293@nixpkgs.nixlore.dev>
In-Reply-To: <495212@nixpkgs.nixlore.dev>
References: <495212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495212#pullrequestreview-4023105293
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks reasonable and `stdenv-linux` builds with this change. The commit message and PR title could be more clear by mentioning that uppercasing is now done by `tr`, "using subshells" is not really important.

> This PR aims to solve issues like #203914 and #254625

I hate that we're having issues like that quarter into the 21st century.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
