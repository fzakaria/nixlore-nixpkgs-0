From: "kayskayskays" <kayskayskays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 16:15:13 +0000
Message-ID: <531392.c4699070714@nixpkgs.nixlore.dev>
In-Reply-To: <531392@nixpkgs.nixlore.dev>
References: <531392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392#issuecomment-4699070714
X-GitHub-Login: kayskayskays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GraysonTinker thank you for the warm welcome, and for the quick response!

Yeah, your concern makes sense, and that line in the README caught my eye too. I still figured nixpkgs made sense though. My reasoning is as follows.

I do realise the package is new and niche, but its my view that it fills a gap in being able to configure macOS applications declaratively without pulling in parts of the Apple SDK. The package allows allows for the archival of `NSColor` and `NSFont` objects, and these objects are required in configuring macOS application plists. I'm planning on adding support for archiving more Cocoa objects in future versions.

The package itself is mature in that it meets what is required of its specialised use case, and I believe it'll also be long lasting. The usage of the package by others is something I can't speak to at the moment, though it does seem realistic (to me, at least).

It feels cleaner to be able to use this tooling from Home Manager/nixpkgs if the package was a part of nixpkgs. I have no "nice" way of extending the macos-terminal module in the ways I envision right now, otherwise, and this same roadblock may be encountered by other devs working on the Nix ecosystem for Darwin. 

I'm also happy to maintain both the upstream and the nixpkgs package.

All that said, I still understand the concern. Just wanted to share my thinking; I'm happy to defer if the consensus is that NUR is more suitable for now.

Thanks again, and please let me know what you think :)
