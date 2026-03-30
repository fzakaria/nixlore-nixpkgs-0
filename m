From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Mon, 30 Mar 2026 20:06:23 +0000
Message-ID: <499357.c4157842436@nixpkgs.nixlore.dev>
In-Reply-To: <499357@nixpkgs.nixlore.dev>
References: <499357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357#issuecomment-4157842436
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing a package without adding alias is a breaking change.

Please include a `warnAlias` in [pkgs/top-level/aliases.nix](https://github.com/NixOS/nixpkgs/blob/master/) when renaming packages, and also mention it in the release note.
