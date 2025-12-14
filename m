From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove remaining `meta = with .*lib;`
Date: Sun, 14 Dec 2025 20:44:00 +0000
Message-ID: <470830.c3652050352@nixpkgs.nixlore.dev>
In-Reply-To: <470830@nixpkgs.nixlore.dev>
References: <470830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470830#issuecomment-3652050352
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther do we need - or want - to add a linter enforcement for `meta = with .*lib;` to `nix fmt`? If so, what's the mechanism we should use?
