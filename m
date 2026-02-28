From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: move env vars into env for structuredAttrs
Date: Sat, 28 Feb 2026 01:09:52 +0000
Message-ID: <492263.c3975945329@nixpkgs.nixlore.dev>
In-Reply-To: <492263@nixpkgs.nixlore.dev>
References: <492263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492263#issuecomment-3975945329
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The number of rebuilds is not so large, but there are a couple of large rebuilds (electron, icon sets). Could retarget to staging if people think that's a good idea.

Previous [electron updates](https://github.com/NixOS/nixpkgs/pull/493809) targeted master, so it's not necessary to target staging.
Personally I find it annoying when I get an hours long electron rebuild when building packages on master, so I'd vote for staging but master should be fine as well.
