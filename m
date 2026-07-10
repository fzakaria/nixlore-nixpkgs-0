From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 17:09:49 +0000
Message-ID: <540436.c4937719931@nixpkgs.nixlore.dev>
In-Reply-To: <540436@nixpkgs.nixlore.dev>
References: <540436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540436#issuecomment-4937719931
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started
- https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29112183567
- https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29112186827

`nixosTests.pdfding.e2e` on aarch64-linux on github actions is an expected failure due to lack of resources but it will run ok on hydra https://hydra.nixos.org/job/nixos/release-26.05/nixos.tests.pdfding.e2e.aarch64-linux
