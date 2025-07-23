From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-applesilicon: init at 0-unstable-2025-07-19
Date: Wed, 23 Jul 2025 12:56:57 +0000
Message-ID: <427208.r3047314394@nixpkgs.nixlore.dev>
In-Reply-To: <427208@nixpkgs.nixlore.dev>
References: <427208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427208#pullrequestreview-3047314394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would likely break whenever changes are made to the QEMU expression in Nixpkgs, so it shouldn't use overrideAttrs (which also has other problems, see https://github.com/NixOS/nixpkgs/pull/421201).  That aside, if we packaged every forked QEMU out there, we'd have hundreds of them, so I'm not sure this is a good idea.  Is the author working on getting their work upstream into QEMU?  That would be a much more sustainable way to have this functionality in Nixpkgs.
