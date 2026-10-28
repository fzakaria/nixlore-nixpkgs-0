From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plugdata
Date: Wed, 28 Oct 2026 20:55:15 +0000
Message-ID: <573588.c6480471078@nixpkgs.nixlore.dev>
In-Reply-To: <573588@nixpkgs.nixlore.dev>
References: <573588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573588#issuecomment-6480471078
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure which input changed, but the [latest commit changing the plugdata package itself](https://github.com/NixOS/nixpkgs/commit/0849a96b0e08194e4c5a029f2a0801924dc5e5d9) works just fine:

``` bash
nix run github:NixOS/nixpkgs/0849a96b0e08194e4c5a029f2a0801924dc5e5d9#plugdata
```
