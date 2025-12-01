From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.nvim-spectre
Date: Mon, 01 Dec 2025 03:32:27 +0000
Message-ID: <464899.c3594380928@nixpkgs.nixlore.dev>
In-Reply-To: <464899@nixpkgs.nixlore.dev>
References: <464899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464899#issuecomment-3594380928
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that https://github.com/nvim-pack/nvim-spectre/blob/master/spectre_oxi/.cargo/config.toml is not applied to rustc, causing the linker error. If I specify the rustc flags manually with RUSTFLAGS, it builds successfully. Maybe nixpkgs has some recent changes that causes cargo config not applied correctly?
