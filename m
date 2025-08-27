From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lib.inNixShell
Date: Wed, 27 Aug 2025 10:08:11 +0000
Message-ID: <436814.c3227589431@nixpkgs.nixlore.dev>
In-Reply-To: <436814@nixpkgs.nixlore.dev>
References: <436814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436814#issuecomment-3227589431
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have deprecation warnings in `lib`, no problem.

Note that the `shellAware` function for Haskell packages also uses it.

> no longer share this mechanism (?).

I had to check because I don't use this feature, which I agree is bad, but `nix develop nix` still sets it, as one data point.

What matters is that we don't need this anymore.
