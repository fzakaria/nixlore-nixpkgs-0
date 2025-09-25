From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Thu, 25 Sep 2025 09:47:11 +0000
Message-ID: <440756.c3333154711@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3333154711
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh the problem was something I didn't notice, presumably because I had `qt6.full` in scope (not so sure how to fix it without pulling that in, but it should be possible). 

For tests, I would maybe look at nixpkgs' [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) or  [`testers`](https://nixos.org/manual/nixpkgs/stable/#chap-testers) attribute set.
I've opened #445993, which you can use as a base.
