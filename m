From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luarocks-packages-updater: fix broken update script; luaPackages: update on 2025-12-24
Date: Fri, 26 Dec 2025 15:44:06 +0000
Message-ID: <474180.r3613628566@nixpkgs.nixlore.dev>
In-Reply-To: <474180@nixpkgs.nixlore.dev>
References: <474180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474180#pullrequestreview-3613628566
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

my bad I forgot I was testing a new snippet to check out github PRs via jujutsu, I was testing master instead of your PR. Nice work. I haven't tested the latest iteration, with `nix run .#luarocks-packages-updater -- add mega.cmdparse`, I noticed ` mega.cmdparse,,,,,,` was added at the end of the list rather than being sorted but not blocking as far as I am concerned. Ty <3

Reviewed-by: teto <teto@users.noreply.github.com>
