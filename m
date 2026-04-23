From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efitools
Date: Thu, 23 Apr 2026 22:05:18 +0000
Message-ID: <512925.c4308580233@nixpkgs.nixlore.dev>
In-Reply-To: <512925@nixpkgs.nixlore.dev>
References: <512925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512925#issuecomment-4308580233
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says https://github.com/NixOS/nixpkgs/commit/4796c15a is first bad commit, but that's a big merge.

```
$ jj bisect run --range 2d05ea51d9287ce51e979874bb21c6e08b668050::e55e5f4aca43f22a36cd8ecb51553fb0774feed7 nix build .#legacyPackages.x86_64-linux.efitools
...
The first bad revision is: xsxlmuru 4796c15a (empty) Merge master into staging-next
```
