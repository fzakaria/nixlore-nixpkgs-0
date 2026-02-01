From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: split info & man outputs
Date: Sun, 01 Feb 2026 10:23:13 +0000
Message-ID: <485337.c3830824224@nixpkgs.nixlore.dev>
In-Reply-To: <485337@nixpkgs.nixlore.dev>
References: <485337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485337#issuecomment-3830824224
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failure is present on branch `staging` too. Not sure how to handle that and for sure that is unrelated. I also verified that on Darwin the info and man pages are generated, so splitting only these outputs should not break the Darwin build.
