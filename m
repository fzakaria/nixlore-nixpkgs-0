From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: Use release timestamp for "now" tests
Date: Mon, 02 Nov 2026 21:50:00 +0000
Message-ID: <582265.c6589344839@nixpkgs.nixlore.dev>
In-Reply-To: <582265@nixpkgs.nixlore.dev>
References: <582265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582265#issuecomment-6589344839
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work for you? Fails for me just as it does without the change:

```
$ nix build github:NixOS/nixpkgs/pull/582265/merge#tzdata -L
...
tzdata> zones America/Phoenix and America/Vancouver identical from now on
tzdata> zones America/Mexico_City and America/Edmonton identical from now on
tzdata> zones America/Jamaica and America/Winnipeg identical from now on
tzdata> make: *** [Makefile:1014: now.ck] Error 1
```
