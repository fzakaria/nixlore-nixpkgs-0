From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musescore: fix qtdeclarative crash
Date: Wed, 03 Jun 2026 13:24:07 +0000
Message-ID: <527324.c4612781985@nixpkgs.nixlore.dev>
In-Reply-To: <527324@nixpkgs.nixlore.dev>
References: <527324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527324#issuecomment-4612781985
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it, and it runs perfectly on my PC.
However, I don't think it is very useful to get this merged quickly to be faster than #527323.
I think so because:
- MuseScore has been broken since 2026-04-07 (as you analyzed), and no one opened an issue before
- This adds more builds for the Hydra server and more cache to store
- This would probably be reverted when #527323 comes to master

Otherwise, it builds and runs fine on x86_64 Linux.
