From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 15:59:08 +0000
Message-ID: <455735.r3381178647@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#pullrequestreview-3381178647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall neutral on this. Some of the organization this disrupts is intentional / something I’ve found useful, but OTOH there are a lot of arbitrary weirdnesses in the file too. The `aliases.nix` file is somewhat unmaintainable with the current system in general, so I guess I’m really fine with any ordering :)

The general clean‐ups are definitely good, and may help with a final round of dropping with https://github.com/NixOS/nixpkgs/pull/427017.

cc @wolfgangwalther – do we want to land this? I think I’ve talked myself into it being a good idea while writing this.
