From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-stable: NoSuchElementException
Date: Mon, 31 Aug 2026 13:44:52 +0000
Message-ID: <557751.c5479263691@nixpkgs.nixlore.dev>
In-Reply-To: <557751@nixpkgs.nixlore.dev>
References: <557751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557751#issuecomment-5479263691
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @7c6f434c , thanks again for your reply.

I have screwed this one up. I thought I had done extensive checks before posting this bug report, but I missed one thing. I had wrongly configured stale environment variables `URE_BOOTSTRAP/PYTHONPATH` (pointing an old nix store path), which was causing the crash. It didn't clear until I rebooted my system (strangely logging in again wasn't enough).

On reinstalling, it is all good. I am really sorry to waste your time on this. I made the bug report in good faith, and Claude AI was urging me to report it! (I will be more careful with AI in the future!)
