From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: talk to the backdoor over a virtio serial port
Date: Sun, 22 Nov 2026 22:54:14 +0000
Message-ID: <591743.c7087164649@nixpkgs.nixlore.dev>
In-Reply-To: <591743@nixpkgs.nixlore.dev>
References: <591743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591743#issuecomment-7087164649
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I also thought of vsock, and that would be great, allowing concurrent requests/responses without any sort of custom framing and whatnot.

Raito and I worked out a plan :) 

>  This issue matches those symptoms, as it's more likely to show up when the build host is under load.

Oh yeah I'm pretty sure I know which issue you're talking about.

To me this is annoying enough to be OK with doing this in the short term while moving towards the vsock-style solution.
