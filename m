From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth headphones do not play audio
Date: Sun, 20 Jul 2025 15:05:36 +0000
Message-ID: <426467.c3094589823@nixpkgs.nixlore.dev>
In-Reply-To: <426467@nixpkgs.nixlore.dev>
References: <426467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426467#issuecomment-3094589823
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reasonably sure it's a kernel issue; I have decided to [import the last `nixos-unstable` commit which shipped `linux-zen` 6.15.4 and pull the kernel (and the kernel only) from that](https://gitlab.com/generic-internet-user/nixos-config/-/commit/c779e7065ed7277efcc9951249d62edadfbc16e9), with the entire rest of the system coming from current `nixos-unstable`, and it works just fine.

(and also unrelatedly found out that `mpv` for some reason pegs one cpu thread to 100% when playing audio, even with `--ao=null` so probably a decoding thing, yes it happens on previous generations, will probably look into that further and report wherever necessary)
