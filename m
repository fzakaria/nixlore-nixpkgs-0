From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 25 Oct 2021 09:34:48 +0000
Message-ID: <142204.c950723168@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-950723168
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit message lacks motivation.

fixed

> They are quite different. fetchTarball does not result in a fixed-output derivation, just a store path, and runs at evaluation time.

Thanks for clarifying. They might be quite different in their implementation, but the fact that both allow to produce an extracted source out of a url and hash makes them similar enough in order to be used interchangeable in most of my use cases.
