From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: remove with lib
Date: Sun, 02 Nov 2025 18:37:23 +0000
Message-ID: <446700.c3478174782@nixpkgs.nixlore.dev>
In-Reply-To: <446700@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700#issuecomment-3478174782
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory `lib` is more future- and past-safe. Sometimes a functionality is promoted to builtin or demoted to nix code. The lib in nixpkgs includes guards for cases when the interpreter does not have this or that builtin.

Further, treating everything as lib avoids the bikeshedding :)
