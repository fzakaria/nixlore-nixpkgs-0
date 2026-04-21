From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: rename to river-classic, 0.3.11 -> 0.3.12
Date: Tue, 21 Apr 2026 06:36:16 +0000
Message-ID: <438738.c4286406167@nixpkgs.nixlore.dev>
In-Reply-To: <438738@nixpkgs.nixlore.dev>
References: <438738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438738#issuecomment-4286406167
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this.  I find the renaming of the module confusing and unnecessary.  I get the renaming of `river-classic`, since it's just a continuation of river `0.3.x`.  There was already `programs.river.package`, which was renamed to `programs.river-classic.package`, now in order to use the `river` package with the existing river module, one needs to set `programs.river-classic.package = pkgs.river`, which IMO, doesn't really make any sense.
