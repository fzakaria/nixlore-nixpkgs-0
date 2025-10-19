From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 14:11:54 +0000
Message-ID: <453291.c3419699243@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419699243
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested again and can confirm that this now works with everything that is currently listed on `search.nixos.org`
> 
> @jopejoe1 can you elaborate how you tested this? this would create more confidence

I build the release tarball with #451424 so that it checks all meta attrs of all packages included in the packages.json file and not silently ignores errors making it possible to check those.
