From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brscan5: ds-640 can't be found
Date: Sat, 01 Aug 2026 23:21:16 +0000
Message-ID: <548146.c5153960327@nixpkgs.nixlore.dev>
In-Reply-To: <548146@nixpkgs.nixlore.dev>
References: <548146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548146#issuecomment-5153960327
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My Brother DS-640 only shows when /etc/sane-libs is set as LD_LIBRARY_PATH

That should be handled by [hardware.sane.enable](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/hardware/sane.nix). Have you set that in your config?
