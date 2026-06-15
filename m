From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] openssl_4_0: 4.0.0 -> 4.0.1; openssl_3: 3.0.20 -> 3.0.21
Date: Mon, 15 Jun 2026 07:39:47 +0000
Message-ID: <531910.c4705642142@nixpkgs.nixlore.dev>
In-Reply-To: <531910@nixpkgs.nixlore.dev>
References: <531910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531910#issuecomment-4705642142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64 I checked
```
nix build -f. openssl_3 openssl_4_0
nix build -f. openssl_3.tests openssl_4_0.tests
```

4.0 is a bit flaky for me, needed a second attempt:
```
80-test_ca.t                           (Wstat: 256 (exited 1) Tests: 20 Failed: 1)
```
