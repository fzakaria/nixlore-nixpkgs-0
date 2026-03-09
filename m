From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.setuptools-rust: Revert "adjust setupHook inclusion condition"
Date: Mon, 09 Mar 2026 14:58:23 +0000
Message-ID: <482866.c4024387827@nixpkgs.nixlore.dev>
In-Reply-To: <482866@nixpkgs.nixlore.dev>
References: <482866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482866#issuecomment-4024387827
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a proposed fix:

- https://github.com/NixOS/nixpkgs/pull/498251

Indeed that `inputs'` line wasn't completely useless.
