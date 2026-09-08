From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeRDP: Persistent Cache bmpSize Desync - Heap OOB Write
Date: Tue, 08 Sep 2026 21:34:14 +0000
Message-ID: <505303.c5592177438@nixpkgs.nixlore.dev>
In-Reply-To: <505303@nixpkgs.nixlore.dev>
References: <505303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505303#issuecomment-5592177438
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `freerdp` 3.24.2 and the latest bump is to 3.31.1 by 7464b5ef1dd9 on master and 7831ea497da4 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
