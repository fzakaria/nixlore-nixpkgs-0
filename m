From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 17:08:02 +0000
Message-ID: <580634.r5740316194@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#pullrequestreview-5740316194
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks sensible overall.

Just one thing, I get the same contents for file.png and newtab.png and AFAIU that's not expected:

```
❯ ~/Projects/nixpkgs-2 nixos/tests/chromium → nix-hash result/file.png                                                                                                           
0c745e106dd97b9f7b1224739b8a3a5c
❯ ~/Projects/nixpkgs-2 nixos/tests/chromium → nix-hash result/newtab.png 
0c745e106dd97b9f7b1224739b8a3a5c
```
