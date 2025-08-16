From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Sat, 16 Aug 2025 04:03:34 +0000
Message-ID: <433710.c3193362223@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3193362223
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to reply to this:

> Maybe I'm off the mark, but why does fromHexString use builtins.fromTOML?

Because Nix has no native integer parsing functions so we just use TOML and JSON 🫠
