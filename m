From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 06 Jan 2026 00:16:42 +0000
Message-ID: <437306.c3712553387@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3712553387
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully none of these overridden versions are used within `python3Packages`, i.e., in `pkgs/development/python-modules`.

Well, they are, to some extent. The assumption is that (hopefully) they are not simultaneously used in the same closure, at least in nixpkgs.
I agree that they are undesirable, but sometimes it's necessary.

> We're not. See my PR for how to do things properly.

In this case you're not getting rid of the variants, you are changing which one is the default. I'm perfectly fine with that, especially if it doesn't introduce any regression. Thanks!
