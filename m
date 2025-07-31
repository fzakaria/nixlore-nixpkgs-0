From: "redchess64" <redchess64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Thu, 31 Jul 2025 13:55:49 +0000
Message-ID: <429624.c3140075049@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3140075049
X-GitHub-Login: redchess64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did a little messing around and found that the package builds on master (and has a cache hit? i thought master didnt do that) but the package is not available on unstable as linux 6.16 hasnt been merged into unstable (i thought unstable was supposed to get stuff first but whatever)
