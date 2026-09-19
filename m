From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 260.2 -> 260.4
Date: Sat, 19 Sep 2026 20:42:24 +0000
Message-ID: <558350.c5745152191@nixpkgs.nixlore.dev>
In-Reply-To: <558350@nixpkgs.nixlore.dev>
References: <558350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558350#issuecomment-5745152191
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, ok, we already figured this out on 261.2, we just didn't include the same backport in 260.4 like @arianvp [suggested](https://github.com/NixOS/nixpkgs/pull/553196#issuecomment-5354601929). It's fixed in 261.3 and 260.5, so obviously we should bump those on their staging branches so we don't need the patches.
