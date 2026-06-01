From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eigen_5: unknown target install-doc on musl
Date: Mon, 01 Jun 2026 12:59:21 +0000
Message-ID: <526648.c4592803118@nixpkgs.nixlore.dev>
In-Reply-To: <526648@nixpkgs.nixlore.dev>
References: <526648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526648#issuecomment-4592803118
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [(lib.cmakeBool "EIGEN_BUILD_DOC" true)];

Yes, that fixed the issue!
