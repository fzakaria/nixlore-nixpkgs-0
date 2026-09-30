From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Wed, 30 Sep 2026 12:52:05 +0000
Message-ID: <567511.c5911674635@nixpkgs.nixlore.dev>
In-Reply-To: <567511@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#issuecomment-5911674635
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A common problem pattern that I found was that lib was not imported before its use in the examples.

:+1: that examples should work on their own.

We could add a new document for "how to get 'lib'" and other FAQ / patterns if that doesnt exist yet
