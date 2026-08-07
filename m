From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/services/service: add flags and flagFormat options
Date: Fri, 07 Aug 2026 15:58:27 +0000
Message-ID: <546008.c5219246659@nixpkgs.nixlore.dev>
In-Reply-To: <546008@nixpkgs.nixlore.dev>
References: <546008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546008#issuecomment-5219246659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass :tada:
```sh
nix-build -A nixosTests.system-services-compliance
nix-build -A nixosTests.ghostunnel-modular  # sanity check
```
