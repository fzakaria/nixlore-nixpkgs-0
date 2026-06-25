From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 08:35:41 +0000
Message-ID: <535097.c4797353156@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#issuecomment-4797353156
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the thing is, the shell_interact for QEMU VMs has really bad UX and was the reason my former boss asked me to build this whole SSH backdoor thing in the first place.

That being said you have a point about the UX.
There's some method to dump all commands from to connect to individual nodes (`dump_machine_ssh()`). I wonder, should have something like shell_interact, but as a wrapper for the SSH backdoor instead?
