From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neorg: enable tests
Date: Mon, 16 Mar 2026 21:32:48 +0000
Message-ID: <495851.c4070716430@nixpkgs.nixlore.dev>
In-Reply-To: <495851@nixpkgs.nixlore.dev>
References: <495851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495851#issuecomment-4070716430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neorg still depends on https://luarocks.org/modules/neorocks/nvim-treesitter-legacy-api which we dont have packaged. I will wait for neorg to remove this dependency.
