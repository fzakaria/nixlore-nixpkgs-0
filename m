From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mesone-nvim: init at 2026-05-05
Date: Sun, 23 Aug 2026 08:51:40 +0000
Message-ID: <555624.c5385153596@nixpkgs.nixlore.dev>
In-Reply-To: <555624@nixpkgs.nixlore.dev>
References: <555624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555624#issuecomment-5385153596
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idk why nixpkgs review isn't posting the full comment. But it builds (i think).

It's because vimplugins are ignored for evaluation by default.
You have to manually add `-p vimPlugins.mesone-nvim` to build them with `nixpkgs-review`.
