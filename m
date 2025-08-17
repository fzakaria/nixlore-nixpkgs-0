From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimplugin-luajit2.1-grug-far.nvim
Date: Sun, 17 Aug 2025 21:59:13 +0000
Message-ID: <434296.c3194678300@nixpkgs.nixlore.dev>
In-Reply-To: <434296@nixpkgs.nixlore.dev>
References: <434296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434296#issuecomment-3194678300
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it wa always broken on stable ? Maybe we can just use the version from unstable which passes the test: try copying the relevant lines in pkgs/development/lua-modules/generated-packages.nix . I dont use stable but I can merge a PR fixing the issue.
