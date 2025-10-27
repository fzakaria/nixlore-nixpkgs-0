From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu: Respect virtualisation.diskSize with useBootLoader
Date: Mon, 27 Oct 2025 11:40:50 +0000
Message-ID: <449945.c3450852585@nixpkgs.nixlore.dev>
In-Reply-To: <449945@nixpkgs.nixlore.dev>
References: <449945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449945#issuecomment-3450852585
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> the VM does not appear to have a disk any larger than 3GB


Yes, this is expected behavior, just as discussed in the two posts before yours. 

> > (however, the logs state `26843545600` bytes). so autoResize is certainly needed and should probably be mentioned somewhere in the option doc

No, at least not "certainly" for the general case. Mentioning `autoResize` in the manual is probably a good idea, but I don't really see how that's related to this PR? If you need/want `autoResize`, that's entirely independent of whether you are using `useBootloader` or not.
