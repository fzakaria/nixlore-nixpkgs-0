From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: force local installation
Date: Thu, 24 Jul 2025 11:48:09 +0000
Message-ID: <427805.r3051305817@nixpkgs.nixlore.dev>
In-Reply-To: <427805@nixpkgs.nixlore.dev>
References: <427805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427805#pullrequestreview-3051305817
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the packaging makes sense, thanks a lot!

But, it still fails to execute for me because it tries to write an updated lockfile: https://github.com/elixir-lsp/elixir-ls/blob/5fa0313564fcfbe0267e8475de41fe45b4be7efb/scripts/installer.exs#L359
