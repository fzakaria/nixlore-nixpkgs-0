From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaraco-test: 5.6.0 -> 5.7.0
Date: Wed, 15 Jul 2026 20:45:20 +0000
Message-ID: <542346.c4985117678@nixpkgs.nixlore.dev>
In-Reply-To: <542346@nixpkgs.nixlore.dev>
References: <542346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542346#issuecomment-4985117678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be causing so many rebuilds. Most of them are due to packages unnecessarily importing `importlib_resources` rather than `importlib.resources`, e.g.

* [ ] python3Packages.chromadb @fabaff @sarahec 
* [x] python3Packages.jaraco-net https://github.com/NixOS/nixpkgs/pull/542355
* [ ] python3Packages.limits @sarahec 
* [ ] python3Packages.pyocd 
* [x] python3Packages.swagger-spec-validator @vanschelven https://github.com/NixOS/nixpkgs/pull/542372
