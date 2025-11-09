From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.rapidocr: not supported on aarch64-linux
Date: Sun, 09 Nov 2025 16:21:58 +0000
Message-ID: <460094.c3508496425@nixpkgs.nixlore.dev>
In-Reply-To: <460094@nixpkgs.nixlore.dev>
References: <460094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460094#issuecomment-3508496425
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent here is to communicate that while it *should* build for aarch64-linux, it currently doesn't due to an upstream bug/limitation. I'm not sure whether it's better to use `broken` or `badPlatforms` in this case since the Nixpkgs manual is a bit ambiguous in this regard, but this package should not build on aarch64-linux and it *will not* work in its current state.
