From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08
Date: Sat, 08 Nov 2025 12:44:26 +0000
Message-ID: <458635.c3506512834@nixpkgs.nixlore.dev>
In-Reply-To: <458635@nixpkgs.nixlore.dev>
References: <458635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458635#issuecomment-3506512834
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it seems this PR was made around the same time as mine, https://github.com/NixOS/nixpkgs/pull/458794 , I probably didn't catch it because the title once said `580.108.05` by error.

I've been using this driver for this whole time- working well so far.

In my case, I added a conditional to keep aarch64 on the previous driver, and x86_64 on the current one. Do we maybe want to use that? From what I've heard, there is no planned aarch64 release.

https://github.com/NVIDIA/open-gpu-kernel-modules/issues/816#issuecomment-3488560396

> Unfortunately, we do not have an aarch64 pre-built release of this driver.
