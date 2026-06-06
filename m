From: "rptb1" <rptb1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: Installing NixOS makes other NixOS installation unbootable
Date: Sat, 06 Jun 2026 06:42:54 +0000
Message-ID: <528133.c4637712005@nixpkgs.nixlore.dev>
In-Reply-To: <528133@nixpkgs.nixlore.dev>
References: <528133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528133#issuecomment-4637712005
X-GitHub-Login: rptb1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that the reason I have a multi-root system is that I *frequently* reboot into different kernels with different drivers, especially graphics drivers, to do stuff that cannot be virtualized.  Although I'm not doing this much with NixOS yet, there's a case for it, especially since Nix doesn't (and maybe can't) work with low level drivers in the way it does with most software.
