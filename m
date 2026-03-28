From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kotatogram-desktop -> tg_owt
Date: Sat, 28 Mar 2026 10:22:43 +0000
Message-ID: <504273.c4147793135@nixpkgs.nixlore.dev>
In-Reply-To: <504273@nixpkgs.nixlore.dev>
References: <504273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504273#issuecomment-4147793135
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, I've removed those patches in the last update of `tg_owt`, but didn't know they're needed for this fork.
Since the last commit to Kotatogram repository was 2 years ago and because of
> tg_owt's master tracks WebRTC from Chromium 123 while Kotatogram is still based on tdesktop version that was using tgcalls/tg_owt tracking WebRTC from Chromium 108.

I think it'd be reasonable to just keep `tg_owt-0-unstable-2024-06-15` and add those patches back for this override.
Shall I do that?
