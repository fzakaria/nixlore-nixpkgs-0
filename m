From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] twenty: init at 2.65.0
Date: Sun, 29 Nov 2026 00:51:26 +0000
Message-ID: <578427.c7248399366@nixpkgs.nixlore.dev>
In-Reply-To: <578427@nixpkgs.nixlore.dev>
References: <578427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578427#issuecomment-7248399366
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to pull in a couple of nice fixes which allows us to have an `updateScript` now!

- https://github.com/NixOS/nixpkgs/pull/591720
- https://github.com/NixOS/nixpkgs/pull/591736

This does require the not-yet-merged https://github.com/NixOS/nixpkgs/pull/594808.

Also added `--use-github-releases` to the nix-update invocation, as upstream seems to tag releases a little while before *actually* releasing them.
