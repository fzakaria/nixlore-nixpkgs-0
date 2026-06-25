From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 07:48:56 +0000
Message-ID: <535097.c4797023999@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#issuecomment-4797023999
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- method: `<machine>.shell_interact()`
- ssh: `sshBackdoor.enable = true;` + `machine:  ssh -o User=root -o ProxyCommand="socat - UNIX-CLIENT:/run/systemd/nspawn/unix-export/machine/ssh" bash` (exact command differs, to be copy-pasted from test driver output)

so what you're saying here is that you find the ssh way so much simpler than the method way you wanna remove the method?

like, i'm cool with the ssh way, but i'm not sure i understand how the method way is more complicated? to me it looked closer to the other way around, so i maybe wouldn't have come up with removing the method myself - hence i in fact tried adding it at #512771.
