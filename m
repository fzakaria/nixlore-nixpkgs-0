From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 19:25:44 +0000
Message-ID: <433154.c3180711534@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3180711534
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that you drop the chroot-realpath package already in the first commit, but then only convert the usage sites to nix-init in the third. Maybe you should delete the package as part of the third commit then? 

I'll try it out and give a more thorough review later, as I'm on mobile currently.

Great work in any case, looking forward to getting this merged!
