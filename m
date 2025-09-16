From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homepage-dashboard: add unixtools.ping to PATH
Date: Tue, 16 Sep 2025 01:03:24 +0000
Message-ID: <442572.c3294479239@nixpkgs.nixlore.dev>
In-Reply-To: <442572@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572#issuecomment-3294479239
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it might be better to adjust the wrapper of the binary so that users of the package _without_ the module also benefit from the fix?

That's a good call; thanks for the suggestion. I will test this out and make sure it works and add to this PR. 

Also, it seems like the package is now unmaintained (@jnsgruk thanks for helping despite not maintaining anymore). I would be happy to pick up maintainer duties for `homepage-dashboard` along with this change. I use homepage frequently and can make sure that it's updated/building.
