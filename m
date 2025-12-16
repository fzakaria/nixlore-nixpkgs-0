From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Tue, 16 Dec 2025 08:21:14 +0000
Message-ID: <470593.c3659344010@nixpkgs.nixlore.dev>
In-Reply-To: <470593@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#issuecomment-3659344010
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I iterated the affected gopass helpers' `go.mod` files and indeed all of these packages use `gopass` as a library and hence don't need `gopass` in the wrapper. It would have been ideal to explain that in the commit messages, but this shouldn't be a blocker :). Thanks again @yzx9 for the contribution!
