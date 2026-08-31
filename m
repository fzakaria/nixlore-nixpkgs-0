From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 31 Aug 2026 13:50:44 +0000
Message-ID: <552047.c5479333865@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5479333865
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for trying to put 5 and 6 on a common basis. 

As for CHICKEN 4, [given that it's unsupported by now](https://wiki.call-cc.org/man/4/The%20User's%20Manual#outdated-chicken-release), I would not include it in this refactoring. In fact, I suggest we prepare to retire it from `nixpkgs` by flagging it with `meta.problems.removal`. WDYT? Should be a separate PR, of course.
