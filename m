From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Sat, 28 Mar 2026 21:57:29 +0000
Message-ID: <474177.c4148887913@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-4148887913
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master, squashed into a single commit, and addressed nix-idiomatic issues:

- Switched from `rec` to `finalAttrs` pattern
- Fixed `pname` to `"trafficserver10"` to match by-name directory
- Removed redundant `outputs = [ "out" ]`
- Removed verbose header comments (not idiomatic for nixpkgs)
- Verified 10.1.1 is still the latest upstream release
- Passes `nixfmt --check` and `nix-instantiate --parse`
