From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/fwupd, fwupd: move efi to and populate /run/fwupd-efi
Date: Wed, 19 Aug 2026 13:28:02 +0000
Message-ID: <553136.c5342811292@nixpkgs.nixlore.dev>
In-Reply-To: <553136@nixpkgs.nixlore.dev>
References: <553136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553136#issuecomment-5342811292
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think the tmpfiles rule is wrong, it will not update the binary. 

Yes, it will not. We should probably just use a symlink with `L+`.

> if we should override the efi path in the module instead of in the package

What would that look like? Setting the path is a build-time flag for fwupd, right?
