From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 22:42:05 +0000
Message-ID: <526191.r4423091793@nixpkgs.nixlore.dev>
In-Reply-To: <526191@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#pullrequestreview-4423091793
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! 🌟

This looks pretty good already! I only have a few minor suggestions.

- Please move the commit where you add yourself as a maintainer before the commit where you add the package. See [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/10056dd40d9aed2d3c7ecbe1a728cae9fb36ac6a/CONTRIBUTING.md#commit-conventions).
- Consider adding [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/654a07279aeafef9e6d44c5bea3534cdba290104/pkgs/README.md#automatic-package-updates) to enable automatic updates
