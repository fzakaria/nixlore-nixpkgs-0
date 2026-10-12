From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 12 Oct 2026 19:51:19 +0000
Message-ID: <571580.c6131513153@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#issuecomment-6131513153
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `git` is a [release-critical package](https://github.com/NixOS/nixpkgs/blob/6fe854f0a3933f9e4b7af9f2ced715476c981f3a/pkgs/top-level/release.nix#L126), and changes to it will be blocked in 4 days. IMO it would be better to go for 27.05 on this

Based on #567960 I think the relevant list of frozen packages is the one at https://nixos.github.io/release-wiki/Release-Critical-Packages.html, which is much more restricted and doesn't include Git.

Nonetheless, I don't see any reason to rush this in, and would rather wait to get more considered commentary from the people this change will affect.
