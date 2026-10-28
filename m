From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solo2-cli: 0.2.2 -> 0.3.0-unstable-2026-08-20, add maintainer
Date: Wed, 28 Oct 2026 21:40:35 +0000
Message-ID: <578605.c6481353948@nixpkgs.nixlore.dev>
In-Reply-To: <578605@nixpkgs.nixlore.dev>
References: <578605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578605#issuecomment-6481353948
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good - it might be worth setting `buildAndTestSubdir` to avoid building everything in the workspace, but tbh it only takes like 1.5 minutes to build and test anyway.
