From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 02 Mar 2026 20:59:06 +0000
Message-ID: <495932.c3986882148@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#issuecomment-3986882148
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, we added https://github.com/mumble-voip/mumble/blob/master/docs/dev/build-instructions/cmake_options.md#use-timestamps to make reproducible builds a tiny bit nicer.

Thank you for the hint! It seems Nix already uses 1980 for reproducibility, but the copyright notes looked a bit confusing this way. So I've added it :)

> Copyright 2005-1980 The Mumble Developers
