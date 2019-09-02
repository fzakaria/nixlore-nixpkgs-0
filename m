From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] types: Fix path.check for cleanSourceWith output
Date: Mon, 02 Sep 2019 12:51:29 +0000
Message-ID: <64691.c527137051@nixpkgs.nixlore.dev>
In-Reply-To: <64691@nixpkgs.nixlore.dev>
References: <64691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64691#issuecomment-527137051
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively one may call `toString x` or check `x.outPath`.
Multiple definitions are possible. Seems like we need to survey its usage in Nixpkgs before we can decide what's best.
