From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: makemkv
Date: Thu, 26 Feb 2026 13:37:28 +0000
Message-ID: <494356.c3966692164@nixpkgs.nixlore.dev>
In-Reply-To: <494356@nixpkgs.nixlore.dev>
References: <494356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494356#issuecomment-3966692164
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this; the package is building without issues on my end. This could potentially be related to a local network restriction. Could you try building it again while connected to a VPN to rule out any connectivity or regional issues?

Note that Hydra does not build this package because of the lib.licenses.unfree restriction.
