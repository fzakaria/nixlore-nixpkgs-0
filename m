From: "iivusly" <iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: xld 20250302: build from source
Date: Tue, 10 Mar 2026 19:16:34 +0000
Message-ID: <482898.c4033833432@nixpkgs.nixlore.dev>
In-Reply-To: <482898@nixpkgs.nixlore.dev>
References: <482898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482898#issuecomment-4033833432
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi sorry for the late reply, I dont think this will be possible because the project depends on ibtool which is not available inside nix. This would require building with Xcode, which currently does not work well within the nix ecosystem. https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md#package-requires-xcodebuild-sec-darwin-troubleshooting-xcodebuild
