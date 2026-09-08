From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Botan: Heap Buffer Over-read in SM2 Decryption via Undersized C3 Hash Field
Date: Tue, 08 Sep 2026 21:49:50 +0000
Message-ID: <505320.c5592337913@nixpkgs.nixlore.dev>
In-Reply-To: <505320@nixpkgs.nixlore.dev>
References: <505320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505320#issuecomment-5592337913
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `botan3` 3.11.0 and the latest bumps are to 3.13.0 by 16902dbdeaec on master and 3.12.0 by 4b31278cdc98 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
