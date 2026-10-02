From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eternal-terminal: fix build
Date: Fri, 02 Oct 2026 13:05:59 +0000
Message-ID: <569401.c5953042648@nixpkgs.nixlore.dev>
In-Reply-To: <569401@nixpkgs.nixlore.dev>
References: <569401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569401#issuecomment-5953042648
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KapJI It seems unlikely that it just builds fine on your end and fails in nixpkgs-review, except perhaps if there have been commits on master meanwhile that change how we build abseil-cpp or protobuf.

I've now pushed a version with a more explicit fix via patch, and it seems to build fine on Darwin (in addition to the previous successful builds on Linux)
