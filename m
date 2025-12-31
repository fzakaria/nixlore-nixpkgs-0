From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 07:11:14 +0000
Message-ID: <470517.c3701598276@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3701598276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worries me a bit that I am now getting different checksums depending on the architecture:

https://buildbot.numtide.com/api/v2/logs/294559/raw_inline
https://buildbot.numtide.com/api/v2/logs/294563/raw_inline
https://buildbot.numtide.com/api/v2/logs/294559/raw_inline

I want to figure out what is going wrong here i.e. if this is a pre-existing issue or caused by recent changes.
