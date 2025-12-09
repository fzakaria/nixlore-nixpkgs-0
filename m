From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Tue, 09 Dec 2025 08:37:14 +0000
Message-ID: <468779.c3631023499@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3631023499
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the rationale looks sound. Let's make a note in the nixpkgs release notes, then do it.

@philiptaron oh gosh I'm so sorry! There are two `build-support/php:` tabs right next to each other and I confused the two. My rationale applied to #468779 :facepalm: 

I think the problem we try to solve her is also solved by https://github.com/NixOS/nixpkgs/pull/459254, no?
There's explicitly no autoloader and bin code in the vendor dir with this change.
