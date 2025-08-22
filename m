From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Fri, 22 Aug 2025 21:17:56 +0000
Message-ID: <432634.c3215685728@nixpkgs.nixlore.dev>
In-Reply-To: <432634@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#issuecomment-3215685728
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM didn't test any builds

```
$ nix-build \
  -A haskellPackages.basic-sop \
  -A haskellPackages.proto-lens-arbitrary \
  -A haskellPackages.proto3-wire \
  -A haskellPackages.records-sop
/nix/store/p30lmyqpfc8zfp6pv866i37nbplbszrh-basic-sop-0.3.0
/nix/store/59gs2gmy27k1kkmxirnsclp2qqw448hv-proto-lens-arbitrary-0.1.2.14
/nix/store/fgw1gbnfjyfxn36ah1r15mplvzw4xsii-proto3-wire-1.4.3
/nix/store/knhz60m4nk46rkan4jx9qdnx82ac58i8-records-sop-0.1.1.1
```
