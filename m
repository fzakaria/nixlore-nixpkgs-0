From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix unsubstituted placeholders in `.desktop`
Date: Fri, 23 Jan 2026 20:23:41 +0000
Message-ID: <481440.c3792241309@nixpkgs.nixlore.dev>
In-Reply-To: <481440@nixpkgs.nixlore.dev>
References: <481440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481440#issuecomment-3792241309
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we need a VM test that checks if we can launch the .desktop file? Kinda unfortunate we broke this on stable

As far as I am aware, this only effected GNOME but no other DE/WM and especially not IceWM, which is what the VM test is currently using. And having a test matrix with every possible DE/WM combination isn't a viable solution to this.

Yes, I agree that it is unfortunate that this happened. But I really don't see how this has a chance of happening any time soon again.

PS: I was aware of this change upstream, as I had to fix another breakage caused by the same CL. It's just that I forgot to double-check the second time.
