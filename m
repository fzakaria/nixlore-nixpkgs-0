From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Wed, 03 Dec 2025 17:44:41 +0000
Message-ID: <460260.r3536208811@nixpkgs.nixlore.dev>
In-Reply-To: <460260@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#pullrequestreview-3536208811
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A [desktop item](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ri/ripplerx/package.nix#L90-L105) would be a nice convenience for the standalone version, even though there does not appear to be a usable icon upstream :(

Comparing to ripplerx, I suspect you might be able to get away with a shorter list of `buildInputs`, considering these are from the same upstream. I think JUCE complains about curl and whatnot at configure time but won’t actually need them.
