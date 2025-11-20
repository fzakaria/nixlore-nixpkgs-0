From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/overlay: `mode` results in `fifo` pipes instead of files
Date: Thu, 20 Nov 2025 12:16:34 +0000
Message-ID: <462972.c3557720265@nixpkgs.nixlore.dev>
In-Reply-To: <462972@nixpkgs.nixlore.dev>
References: <462972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462972#issuecomment-3557720265
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would fix this in the python script that creates the composefs file, btw, not in the nix type.
