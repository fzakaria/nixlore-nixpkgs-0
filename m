From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksh has been archived
Date: Tue, 21 Oct 2025 03:03:18 +0000
Message-ID: <453415.c3424488241@nixpkgs.nixlore.dev>
In-Reply-To: <453415@nixpkgs.nixlore.dev>
References: <453415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453415#issuecomment-3424488241
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian uses `ksh93` and have `ksh` as a transitional package, we can do similar by making `ksh` a alias of `ksh93` with warnings.

Also there seem to be small imcompatabilites according to https://github.com/ksh93/ksh#build:
> On systems ... where /bin/ksh is not ksh93 ... you'll want to ... avoid loading it on startup -- unless you can edit it to make it compatible with ksh93. This generally involves differences in the declaration and usage of local variables in functions.
