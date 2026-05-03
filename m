From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 14:05:28 +0000
Message-ID: <516017.c4366349808@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4366349808
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were you able to actually play the game without `ENHANCED_SYMBOLS`? I was just stuck on a black screen and I needed to revert the change to actually play the game (on a macOS system running XQuartz, which would not run into the aforementioned font issue).

I can play it without `ENHANCED_SYMBOLS`, yes. I've tested on both XWayland, and X11 (Xorg). It opens quite a few selection windows before actually rendering anything.
https://github.com/user-attachments/assets/47a05414-cbbd-42bb-a317-3a8b82a1d184
