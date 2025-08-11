From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgsl-analyzer: don't build xtask
Date: Mon, 11 Aug 2025 22:24:22 +0000
Message-ID: <432821.c3177072522@nixpkgs.nixlore.dev>
In-Reply-To: <432821@nixpkgs.nixlore.dev>
References: <432821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432821#issuecomment-3177072522
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure, [xtask](https://github.com/matklad/cargo-xtask) is a development pattern where cargo workspaces contain a module intended to run arbitrary code used for development (e.g. generation of shell completions or man pages). They are not intended to be used by an end user, so we shouldn't build or install them.
