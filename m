From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Mon, 09 Feb 2026 15:08:04 +0000
Message-ID: <487390.c3872287832@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3872287832
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for context, I would like to make it possible for home-manager to just skip wrapping `neovim-unwrapped` entirely in most cases. Also I noticed we have `withRuby ? true` in wrapNeovimUnstable which I find odd especially as the legacy wrapper defaults it to false. I might disable it in a separate PR.
