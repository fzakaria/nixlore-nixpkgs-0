From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 15:45:21 +0000
Message-ID: <587727.r5911184765@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#pullrequestreview-5911184765
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, another list of changes here. I have applied them and tested it out, so I know they work. Most of them are deletions of inputs which are not needed by this program. You basically need `fontConfig` and `libGl`, that's it. `jre` will pull in the rest at runtime. Since this also does not need a C compiler, I'd also recommend changing from `stdenv` to `stdenvNoCC`, which I had mentioned in my previous review.
