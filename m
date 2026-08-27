From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cross compilation from Darwin
Date: Thu, 27 Aug 2026 23:25:21 +0000
Message-ID: <556278.c5446411332@nixpkgs.nixlore.dev>
In-Reply-To: <556278@nixpkgs.nixlore.dev>
References: <556278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556278#issuecomment-5446411332
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a bunch of changes on `master` too that should also help. Please rebase this onto that? You will essentially be catching up `master` with `staging` in that case (but behind the the existing conditional to avoid a mass rebuild), which is good.
