From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.xapian: missing dist-info files
Date: Sat, 26 Jul 2025 08:59:18 +0000
Message-ID: <428201.c3121535557@nixpkgs.nixlore.dev>
In-Reply-To: <428201@nixpkgs.nixlore.dev>
References: <428201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428201#issuecomment-3121535557
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, well I don't see why this fails. 

You should ask the `notmuch2` maintainer, if that is your issue, which is @teto !

The `python3Packages.xapian` package does not have a maintainer, but you could ask @jonringer who contributed to it, what's going wrong here.

---

Just to make sure: There's also a `xapian-bindings` package on pypi (https://github.com/ninemoreminutes/xapian-bindings) - which we do not have in nixpkgs! From what I see, `notmuch-sync` depends on _that one_, doesn't it?
