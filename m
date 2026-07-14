From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BRLTTY: missing Polkit support prevents Orca from using BRLAPI
Date: Tue, 14 Jul 2026 12:30:13 +0000
Message-ID: <540757.c4969155732@nixpkgs.nixlore.dev>
In-Reply-To: <540757@nixpkgs.nixlore.dev>
References: <540757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540757#issuecomment-4969155732
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this and for being willing to test it on real hardware.
I believe the Polkit integration should be Linux-only. BRLTTY itself supports other platforms, but this particular integration is relevant to Linux desktop sessions and BrlAPI access.
Yes, I tested this with a real Braille display. I have also used BRLTTY on Arch Linux and Debian, where Orca can access BrlAPI without this issue. So far, the missing Polkit support is the main packaging difference I have identified; I have not noticed another specific missing feature that should be added at the moment.
