From: "mjerabek" <mjerabek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.corefreq: 2.1.0 -> 2.1.2
Date: Sun, 09 Aug 2026 19:15:21 +0000
Message-ID: <522195.c5233396152@nixpkgs.nixlore.dev>
In-Reply-To: <522195@nixpkgs.nixlore.dev>
References: <522195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522195#issuecomment-5233396152
X-GitHub-Login: mjerabek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

corefreq 2.1.1 fixes a lockup error (["Fix atomic/IPI context issues in controller and sampling paths"](https://github.com/cyring/CoreFreq/commit/81469b10c7c89be8f793fa2ee0b922a4f7502f3b)) that I ran into today (https://github.com/cyring/CoreFreq/issues/574#issuecomment-5233326433).

I'll add an override locally, but having this merged would be nice  🙏
