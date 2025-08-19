From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.4.26 -> 0.5.6
Date: Tue, 19 Aug 2025 04:42:35 +0000
Message-ID: <434199.c3199184610@nixpkgs.nixlore.dev>
In-Reply-To: <434199@nixpkgs.nixlore.dev>
References: <434199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434199#issuecomment-3199184610
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, are you on a darwin system? I've been unable to get rebuilds for darwin-based packages to work on my machine. Its why the `teamviewer` package has no darwin support at the moment, unable to get it to work and even if I did, unable to update hashes.

Yes, it does. However, I'm running `nixpkgs-review` locally on my aarch64-darwin machine and the build for x86_64-linux fails due to https://github.com/golang/go/issues/69255 (the compilation of the opencode.tui fails, but I'm still able to build opencode.node_modules). That's why I'm usually just building for aarch64.
