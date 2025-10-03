From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: missing multilib support
Date: Fri, 03 Oct 2025 21:23:11 +0000
Message-ID: <448128.c3367250668@nixpkgs.nixlore.dev>
In-Reply-To: <448128@nixpkgs.nixlore.dev>
References: <448128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448128#issuecomment-3367250668
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't appear to be any features required for 32-bit in either project, but maybe a relatively recent monado/wivrn/xriver is needed. You can see details in the "Steps to reproduce" for the xrizer [HL2: VR bug report](https://github.com/Supreeeme/xrizer/issues/169). It seems the gentoo ebuild for wivrn is currently using 25.8, although I'm not sure what version of monado that implies.

No rush on the feature as there aren't that many games that require it.
