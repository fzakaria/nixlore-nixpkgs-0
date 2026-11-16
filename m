From: "zeha" <zeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 1.14.9 -> 1.14.15
Date: Mon, 16 Nov 2026 09:30:26 +0000
Message-ID: <587789.c6912607419@nixpkgs.nixlore.dev>
In-Reply-To: <587789@nixpkgs.nixlore.dev>
References: <587789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587789#issuecomment-6912607419
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only the hash for `aarch64-darwin` was changed, so the ones for `x86_64-linux` and `aarch64-linux` would be wrong.
> 
> The url for `aarch64-darwin` seems to exist, even if I cannot find it in the official release page. The ones for `x86_64-linux` and `aarch64-linux` are 404 not found though.

Right. 1.14.15 is in the official changelog, but there seem to be no builds for Linux. Maybe they don't publish builds for all OSes for each release.

Don't know how to proceed on this. Should the pkg be split somehow?
