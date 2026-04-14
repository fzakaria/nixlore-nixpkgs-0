From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: update dependencies
Date: Tue, 14 Apr 2026 21:19:40 +0000
Message-ID: <504236.c4247219440@nixpkgs.nixlore.dev>
In-Reply-To: <504236@nixpkgs.nixlore.dev>
References: <504236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504236#issuecomment-4247219440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 878bcac756d3bedb3742c71fdfaa02980529412a doesn't change the output of
```sh
nix why-depends -f . python3.pkgs.afdko cmake
```
but agree this shouldn't be in the closure.
