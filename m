From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Thu, 30 Jul 2026 22:46:20 +0000
Message-ID: <506303.c5137045650@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-5137045650
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SomeoneSerge that could be something you're interested in.

[Certainly](https://github.com/NixOS/nix/issues/4623#issuecomment-1869888201).

A lot to catch up with, has anybody got a `tree` of an example output path handy?
IMO for a proper solution we need a wider interface from Nix (or whatever in its place):

1. Nix's recursive hash is useless reusability-wise
2. We need to be able for Xet's chunks or Git's packs to be transparently placed in and, during downloading, reused from the (snix-)castore (or its equivalent).
