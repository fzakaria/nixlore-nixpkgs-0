From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Wed, 03 Sep 2025 07:10:59 +0000
Message-ID: <433687.c3247972355@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3247972355
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main concern is, that go updates for golangci-lint require code changes (eg [golangci/golangci-lint@fca8610](https://github.com/golangci/golangci-lint/commit/fca8610ee8fe3bf0bc2e8b7be7c674dd26aaa289))

That commit is in 2.4.0, which is on nixpkgs master.

> so how can we move forward here?

IMO we should build with buildGo125Module in this case.
