From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 16:48:01 +0000
Message-ID: <490608.c3904797140@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#issuecomment-3904797140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the builds I wrote in the [PR's top-level comment](https://github.com/NixOS/nixpkgs/pull/490608#issue-3943615027) didn't work, and upstream's hand-written configure script is so messy that I understand why our expression is messy too and tries to compensate upstream :). I still managed to simplify things a bit, and more importantly I edited the related comments.
