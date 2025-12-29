From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Mon, 29 Dec 2025 15:36:01 +0000
Message-ID: <467091.c3696838805@nixpkgs.nixlore.dev>
In-Reply-To: <467091@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#issuecomment-3696838805
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn you are right. I'm sorry about that and I wish Python packages had a `.overrideAttrs(final: prev:` style overriding possible...

https://github.com/NixOS/nixpkgs/issues/258246

I'm open to implementing a workaround just for beets though.
