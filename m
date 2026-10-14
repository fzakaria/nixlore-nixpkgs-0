From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on/for ppc64
Date: Wed, 14 Oct 2026 17:04:08 +0000
Message-ID: <458983.c6173832273@nixpkgs.nixlore.dev>
In-Reply-To: <458983@nixpkgs.nixlore.dev>
References: <458983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458983#issuecomment-6173832273
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, seems like a fix for the `mksnapshot` crash was found? https://salsa.debian.org/js-team/nodejs/-/merge_requests/25

> - `mksnapshot` runs during the build;

Given upstream's earlier response to issues on powerpc64-linux:

> We […] will not support or evaluate any future changes on Linux ppc64be.

…I have doubts about this finding its way upstream though…
