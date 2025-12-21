From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: switch broken unmaintained razor grammar to newer version
Date: Sun, 21 Dec 2025 11:11:19 +0000
Message-ID: <472724.c3678697999@nixpkgs.nixlore.dev>
In-Reply-To: <472724@nixpkgs.nixlore.dev>
References: <472724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472724#issuecomment-3678697999
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend using the [`0-unstable-YYYY-MM-DD` version convention](https://github.com/OPNA2608/nixpkgs/blob/master/pkgs/README.md#versioning) for consistency with the other grammars.

This will automap to a PEP 440 compatible ID via 19713c71fd74ff8c9131eea66cfac5b815822271 and also ensure compatibility with the update script following addition if a release tag is not available.
