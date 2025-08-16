From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: fix build at 3.0.2
Date: Sat, 16 Aug 2025 01:39:17 +0000
Message-ID: <433937.c3193130642@nixpkgs.nixlore.dev>
In-Reply-To: <433937@nixpkgs.nixlore.dev>
References: <433937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433937#issuecomment-3193130642
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh. Last time we had some difficulty getting this to build on Darwin also. The fix was this:

https://github.com/NixOS/nixpkgs/pull/243027#issuecomment-1634547646

This looks kind of similar in that it's trying to build fsevents from source and failing.

@reckenrode, you helped out a lot the first time around. Any chance you can see why this is failing? Thanks!
