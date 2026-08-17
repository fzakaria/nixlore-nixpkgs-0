From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/fwupd, fwupd: move efi to and populate /run/fwupd-efi
Date: Mon, 17 Aug 2026 06:53:40 +0000
Message-ID: <553136.c5312813314@nixpkgs.nixlore.dev>
In-Reply-To: <553136@nixpkgs.nixlore.dev>
References: <553136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553136#issuecomment-5312813314
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor you were a bit fast to merge this after a day only without any maintainer feedback. I was planning to look into this in more detail first.

I assume that you actually ran the fwupd tests before merging?

I also think the tmpfiles rule is wrong, it will not update the binary. And I'm still not sure if we should override the efi path in the module instead of in the package, so that the standalone package doesn't silently break.
