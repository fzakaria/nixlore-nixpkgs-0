From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Feature Request - Implementing security by default
Date: Sat, 20 Jun 2026 19:00:32 +0000
Message-ID: <533344.c4759691069@nixpkgs.nixlore.dev>
In-Reply-To: <533344@nixpkgs.nixlore.dev>
References: <533344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533344#issuecomment-4759691069
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Security" is an arbitrary target, because everyone's threat model differs. We try to set meaningful defaults, but without jeopardising usability. Most of the (popular) systemd services tend to be hardened as much as possible. Nevertheless, we are not going to extremes in this distro like replacing the memory allocator or so on.

For your specific example, allowing editing of boot entries has such a narrow scope of possible exploitation (physical or KVM access, by which point, you are 100% screwed anyway), yet disabling it would sharply affect usability for the average user.

If you have a concrete request to change a default, that's at least discussable - this probably isn't.
