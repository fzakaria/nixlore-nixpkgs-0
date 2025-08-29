From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_xcodegen_2.42.0_=E2=86=92_2.44.1?=
Date: Fri, 29 Aug 2025 00:34:45 +0000
Message-ID: <437854.c3235347229@nixpkgs.nixlore.dev>
In-Reply-To: <437854@nixpkgs.nixlore.dev>
References: <437854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437854#issuecomment-3235347229
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for opening this, because I'm realizing that after I did the initial investigation I kept all the information in my head and didn't write it down anywhere.

[XcodeGen 2.43.0](https://github.com/yonaskolb/XcodeGen/releases/tag/2.43.0) [updates the swift-tools-version of the package to 5.9](https://github.com/yonaskolb/XcodeGen/pull/1489), and nixpkgs Swift is currently stuck at version 5.8, so we can't build versions of XcodeGen newer than 2.42 from source until Swift is bumped.
