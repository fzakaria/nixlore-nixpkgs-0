From: "tjarratt" <tjarratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 03:09:37 +0000
Message-ID: <462933.c3550497754@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3550497754
X-GitHub-Login: tjarratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I'm still seeing this problem on darwin arm64 when running `nix-shell -p vscode-extensions.eamodio.gitlens -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/28e859cf32aff1abe82537841c163034ab0fc84c.tar.gz`

(as of the time of this writing `28e859cf32aff1abe82537841c163034ab0fc84c` is the tip of nixpkgs master branch)
