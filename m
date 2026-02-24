From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opus-tools
Date: Tue, 24 Feb 2026 16:39:26 +0000
Message-ID: <493680.c3953353739@nixpkgs.nixlore.dev>
In-Reply-To: <493680@nixpkgs.nixlore.dev>
References: <493680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493680#issuecomment-3953353739
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libopusenc` package is built from the mozilla CDN,

https://github.com/NixOS/nixpkgs/blob/dd663308d8552d1fd785498da112ae7cda645ef8/pkgs/by-name/li/libopusenc/package.nix#L14

And they don't have `libopusenc` `v0.3.0` out (yet?),
- https://download.cdn.mozilla.net/pub/mozilla.org/opus/
