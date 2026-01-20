From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin Build failure: uhd
Date: Tue, 20 Jan 2026 12:10:56 +0000
Message-ID: <476248.c3772579360@nixpkgs.nixlore.dev>
In-Reply-To: <476248@nixpkgs.nixlore.dev>
References: <476248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476248#issuecomment-3772579360
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream seems incapable of fixing this issue for us (they don't have access to a Darwin machine), in this PR:

- https://github.com/NixOS/nixpkgs/pull/481933

I'm marking `uhd` as broken on Darwin, while maintaining Gnuradio evaluating and building.
