From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Tue, 16 Dec 2025 01:56:22 +0000
Message-ID: <470866.c3658368459@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866#issuecomment-3658368459
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce the same build failure directly from your branch. Could you please confirm it builds for you?

(FYI I also tried the tip of upstream main branch - `415e958463362229fa12a2f13b7d0118d8e2911c` - in hope it may fix the issue - there were some macos related fixes for `init` build - but it didn't help.)
