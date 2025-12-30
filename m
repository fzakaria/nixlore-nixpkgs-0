From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Tue, 30 Dec 2025 19:53:46 +0000
Message-ID: <474920.c3700327000@nixpkgs.nixlore.dev>
In-Reply-To: <474920@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#issuecomment-3700327000
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A neovim.tests` passes. It doesn't change much actually but makes it easier for outsiders to replace the neovim wrapper.
