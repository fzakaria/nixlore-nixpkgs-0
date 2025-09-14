From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 14:17:17 +0000
Message-ID: <442886.c3289582382@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#issuecomment-3289582382
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, this isn't a thing yet? I don't think I ever used it, but I am surprised. Like... how?

FWIW, if I were to use `nixos-rebuild -f` or similar, I would just use `lib/eval-config.nix` which had these arguments all along. The `default.nix` is a wrapper that does almost nothing. But I guess `nix-build <nixpkgs/nixos>` is the closest we have to a blessed API for this pattern (which is not really promoted much).
