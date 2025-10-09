From: "mark-boute" <mark-boute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencpn
Date: Thu, 09 Oct 2025 13:04:07 +0000
Message-ID: <450245.c3385776247@nixpkgs.nixlore.dev>
In-Reply-To: <450245@nixpkgs.nixlore.dev>
References: <450245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450245#issuecomment-3385776247
X-GitHub-Login: mark-boute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have opened up [#450273](https://github.com/NixOS/nixpkgs/pull/450273) which should resolve this issue. Can you please test it with `nix run github:ungeskriptet/nixpkgs/opencpn#opencpn -L`?

Works for me!

Quick question:
- How was this missing lib resulting in that CMake error?
