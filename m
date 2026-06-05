From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfding: 1.7.2 -> 1.8.0
Date: Fri, 05 Jun 2026 07:38:10 +0000
Message-ID: <528214.c4629255965@nixpkgs.nixlore.dev>
In-Reply-To: <528214@nixpkgs.nixlore.dev>
References: <528214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528214#issuecomment-4629255965
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdfding.passthru.tests.e2e` requires some heavy resources, but it fails on github actions on aarch64-linux due to lack of KVM and the nature of end to end tests for pdfing being heavy.

It runs successfully locally.
