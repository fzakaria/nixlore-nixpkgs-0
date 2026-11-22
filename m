From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: talk to the backdoor over a virtio serial port
Date: Sun, 22 Nov 2026 16:15:57 +0000
Message-ID: <591743.c7081940289@nixpkgs.nixlore.dev>
In-Reply-To: <591743@nixpkgs.nixlore.dev>
References: <591743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591743#issuecomment-7081940289
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I also thought of vsock, and that would be great, allowing concurrent requests/responses without any sort of custom framing and whatnot.

> fixing immediate issues

I'm not aware of a _specific_ case in `nixosTests`, but I'd take any improvement that solves the flakiness that sometimes just shows up and can't be reproduced locally.
This issue matches those symptoms, as it's more likely to show up when the build host is under load.
I don't think it's a *frequently* occurring issue, but any kind of jank is, in my experience, demotivating when working on test failures, and that's important work to be done.
