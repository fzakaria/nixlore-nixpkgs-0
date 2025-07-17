From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.4.0 -> 0.7.0
Date: Thu, 17 Jul 2025 09:24:11 +0000
Message-ID: <425917.r3028664015@nixpkgs.nixlore.dev>
In-Reply-To: <425917@nixpkgs.nixlore.dev>
References: <425917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425917#pullrequestreview-3028664015
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at other packages, such as [`just`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ju/just/package.nix), I came across a neat approach for installing shell completions. What are your thoughts on adopting a similar method here?

I would suggest keeping `versionCheckHook` as a basic verification to ensure the built binary is executable.
