From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbedit: 15.5.5 -> 16.0.3
Date: Wed, 09 Sep 2026 04:16:27 +0000
Message-ID: <558133.r5149672576@nixpkgs.nixlore.dev>
In-Reply-To: <558133@nixpkgs.nixlore.dev>
References: <558133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558133#pullrequestreview-5149672576
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it was really this easy to bump, I would have just done it myself. As I mentioned in my issue report:

> tried bumping but the app is flagged due to being modified and being in the nix store (same as https://github.com/NixOS/nixpkgs/issues/320494), even though dontFixup is true

So, this package is broken on `aarch64-darwin` afaict.

We don't support `x86_64-darwin` as it's a dead platform, so that's kind of pointless to test on.

> verified build on Linux.

???? it's a closed source macos-only app???
