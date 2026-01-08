From: "exaexa" <exaexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.selda{,-json,-sqlite}: unbreak
Date: Thu, 08 Jan 2026 08:42:14 +0000
Message-ID: <469710.c3722818324@nixpkgs.nixlore.dev>
In-Reply-To: <469710@nixpkgs.nixlore.dev>
References: <469710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469710#issuecomment-3722818324
X-GitHub-Login: exaexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, just fyi -- we just got everything into place and the release is [out on hackage](https://hackage.haskell.org/package/selda-0.5.2.1). Sorry for the delay, there was some logistics involved. Also, I had to move the `0.5.2.1` tag in the repo-- please bump your git if you used the tag for anything (there's only metadata changes, no functional difference should be detectable).

Given the amount of compat version bumps and the gap between releases, please do let us know in case you detect any further compat issues. :)
