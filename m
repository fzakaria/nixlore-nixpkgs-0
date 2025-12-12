From: "kaasboteram" <kaasboteram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Fri, 12 Dec 2025 12:30:11 +0000
Message-ID: <469880.c3646299003@nixpkgs.nixlore.dev>
In-Reply-To: <469880@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#issuecomment-3646299003
X-GitHub-Login: kaasboteram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I prefer Bob because you don't have to look up which Nixpkgs version contains which Neovim version, you can just run `bob use <NEOVIM_VERSION>` directly. You can also use nightly Neovim versions without compiling them yourself like you'd do with neovim-nightly-overlay.
From what I've tested both Bob itself and the resulting Neovim installs work as expected.
