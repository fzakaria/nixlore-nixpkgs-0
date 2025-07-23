From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: add patch to fix crashing on darwin
Date: Wed, 23 Jul 2025 19:49:16 +0000
Message-ID: <427036.c3109926687@nixpkgs.nixlore.dev>
In-Reply-To: <427036@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036#issuecomment-3109926687
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@al3xtjames that's interesting...~~aren't the (regular) linux fakeroot builds sandboxed...shouldn't they fail when being used then?
i'm not running linux right now so i can't test it :(~~

EDIT: oh wait never mind, i had a look at your link, it's darwin-specific...hm, well maybe we can add tests?
so that they get executed both in and out of the sandbox and would catch things like this
