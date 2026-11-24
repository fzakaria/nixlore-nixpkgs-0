From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XSParseKeyword: 0.48 -> 0.51
Date: Tue, 24 Nov 2026 01:03:31 +0000
Message-ID: <590390.r6032036970@nixpkgs.nixlore.dev>
In-Reply-To: <590390@nixpkgs.nixlore.dev>
References: <590390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590390#pullrequestreview-6032036970
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://metacpan.org/release/PEVANS/XS-Parse-Keyword-0.51/diff/PEVANS/XS-Parse-Keyword-0.48

read through the source, it looks very small and low-risk. built on all three major platforms, and built the direct revdeps (`-A perlPackages.FutureAsyncAwait -A perlPackages.ObjectPad -A perlPackages.SyntaxKeywordTry`) on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
