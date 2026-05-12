From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litellm: 1.83.7 -> 1.83.14
Date: Tue, 12 May 2026 22:01:30 +0000
Message-ID: <519539.c4435173046@nixpkgs.nixlore.dev>
In-Reply-To: <519539@nixpkgs.nixlore.dev>
References: <519539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519539#issuecomment-4435173046
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~need to hold and debug, I'm noticing some broken imports when I run certain commands~~

Fixed: was missing a new dep: `restrictedpython`. Proxy server starts as expected now
