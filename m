From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pure-lua -> vimPlugins.moonlight
Date: Mon, 17 Nov 2025 14:27:24 +0000
Message-ID: <462405.c3542131247@nixpkgs.nixlore.dev>
In-Reply-To: <462405@nixpkgs.nixlore.dev>
References: <462405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462405#issuecomment-3542131247
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the alias was initially an error, we should keep it to avoid breaking configs but maybe add a warning `pure-lua = lib.warn "Please replace pure-lua with moonlight-nvim as this name was an error" moonlight-nvim;` or something along those lines ?
