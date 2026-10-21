From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Wed, 21 Oct 2026 01:35:43 +0000
Message-ID: <574002.c6305832695@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#issuecomment-6305832695
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the SourceKit-LSP build failure on Linux. I also fixed a bug in `fetchSwiftPMDeps` that was exposed by trying to package Swift Bundler, which is still using a version 1 resolved file. I also added an update script helper that can be sequenced with other updaters to update SwiftPM deps (added for Swift Bundler but used with Swiftly in this PR). I also rebased on staging to fix the conflict with Handy.
