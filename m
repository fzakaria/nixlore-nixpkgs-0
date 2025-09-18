From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: do not try to copy closure when running dry-build
Date: Thu, 18 Sep 2025 23:57:31 +0000
Message-ID: <444166.c3310039775@nixpkgs.nixlore.dev>
In-Reply-To: <444166@nixpkgs.nixlore.dev>
References: <444166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444166#issuecomment-3310039775
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test in a moment. Just a curious thought: Isn't the copying also skippable when target_host == build_host?

Probably, but this is more tricky to check correctly since you need to normalize the target and build hostnames. It is easier to just leave it to the `nix copy` to figure out if the copy is necessary or not.
