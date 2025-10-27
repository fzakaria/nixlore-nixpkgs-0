From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: terminal output broken with ControlPersist
Date: Mon, 27 Oct 2025 15:52:09 +0000
Message-ID: <456221.c3452034021@nixpkgs.nixlore.dev>
In-Reply-To: <456221@nixpkgs.nixlore.dev>
References: <456221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456221#issuecomment-3452034021
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openssh.com/releasenotes.html#10.2p1 gives me an ssl protocol error at the moment, but https://salsa.debian.org/ssh-team/openssh/-/blob/master/ChangeLog?ref_type=heads says that the fix is indeed in 10.2p1 (as beae06f56e0d0a66ca535896149d5fb0b2e8a1b4).

So yes this will be fixed by the new version.
