From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd: unsafeDiscardReferences.out = true
Date: Thu, 12 Feb 2026 12:46:59 +0000
Message-ID: <489274.c3890759855@nixpkgs.nixlore.dev>
In-Reply-To: <489274@nixpkgs.nixlore.dev>
References: <489274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489274#issuecomment-3890759855
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, but yea I do think we should include the change in `makeInitrd` as well.

I’ve included the change in `make-initrd` too.
`make-initrd-ng` is straightforward, but the Bash logic in `make-initrd` is a bit trickier, so I’m not fully confident I handled all cases correctly. The script initrd build successfully on my local machine. Please let me know if you spot anything off or have suggestions.
