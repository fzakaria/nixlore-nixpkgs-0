From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Sun, 30 Aug 2026 12:13:50 +0000
Message-ID: <536538.c5468614978@nixpkgs.nixlore.dev>
In-Reply-To: <536538@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#issuecomment-5468614978
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I finally understood what's going on here with the priorities of `lib.mkDefault` v.s `lib.mkOptionDefault` v.s plain assignment. I still think it is a bit excessive, but it shouldn't be a blocker. Hence, I'm merging.
