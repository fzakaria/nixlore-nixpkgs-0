From: "jacques-ivy" <jacques-ivy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso doesn't appear to work in bhyve
Date: Sun, 04 Oct 2026 13:05:39 +0000
Message-ID: <569320.c5980252702@nixpkgs.nixlore.dev>
In-Reply-To: <569320@nixpkgs.nixlore.dev>
References: <569320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569320#issuecomment-5980252702
X-GitHub-Login: jacques-ivy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomalexander
Thanks, yeah attaching it as a disk works, I still think someone with access to a cd burner or another hypervisor should check whether this is an issue on the nix side (I doubt it is bhyve as attaching as a cd works perfectly fine with any other iso I've encountered).
If it is on the nix side it should either preferably be fixed or clearly documented that cd boot is not supported, as currently https://nixos.org/downloads states that burning to a CD/DVD is an option.
