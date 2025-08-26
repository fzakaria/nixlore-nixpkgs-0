From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygls: 1.3.1 -> 2.0.0a6
Date: Tue, 26 Aug 2025 22:11:18 +0000
Message-ID: <436353.c3225882546@nixpkgs.nixlore.dev>
In-Reply-To: <436353@nixpkgs.nixlore.dev>
References: <436353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436353#issuecomment-3225882546
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#436449 won't help us either, since packages that depend on pygls will also have to be updated to use 2.0.0.

I opened #437306 to re-introduce the 2023 version of lsprotocol for pygls, and I'm closing this PR in favour of it.
