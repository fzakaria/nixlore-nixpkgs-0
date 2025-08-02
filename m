From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: Contains x86_64-linux binaries on aarch64-linux
Date: Sat, 02 Aug 2025 22:28:27 +0000
Message-ID: <430486.c3146795459@nixpkgs.nixlore.dev>
In-Reply-To: <430486@nixpkgs.nixlore.dev>
References: <430486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430486#issuecomment-3146795459
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a [known issue, unfortunately.](https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661164845) Unless something has changed, Google doesn't ship aarch64-linux SDK components, and ships x86-64 ones with arch set to all.

Edit: I see you tagged that in the PR description. Yeah, let's keep this issue as the tracking issue for it. We should really support it if Google does.
