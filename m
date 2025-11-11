From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coiled: 1.128.2 -> 1.129.1
Date: Tue, 11 Nov 2025 10:59:19 +0000
Message-ID: <460091.c3516308774@nixpkgs.nixlore.dev>
In-Reply-To: <460091@nixpkgs.nixlore.dev>
References: <460091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460091#issuecomment-3516308774
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> FAILED tests/test_knockknock.py::test_knockknock_some_gil - assert 0.2 < 0.1753208339214325
> ```
Hi @Sigmanificient !

I would assume it's okay to ignore this error, the error comes from a test related to `gilknocker` packages, two weeks back we updated it and the same test was [passing](https://github.com/daspk04/nixpkgs-review-gha/actions/runs/18800092989/job/53646316907#step:6:1345). I have noticed earlier as well it fails on CI but works locally [c.f](https://github.com/NixOS/nixpkgs/pull/424057#issuecomment-3060817168). Sadly I cannot test as I don't have a Mac.
