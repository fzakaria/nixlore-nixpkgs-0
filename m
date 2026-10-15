From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolens: init at 0.3.4
Date: Thu, 15 Oct 2026 04:29:34 +0000
Message-ID: <572911.c6184433601@nixpkgs.nixlore.dev>
In-Reply-To: <572911@nixpkgs.nixlore.dev>
References: <572911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572911#issuecomment-6184433601
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage, the cleanup is done, in protolens 0.3.4: the editor key now opens the user's own `VISUAL`/`EDITOR`, with the user's configuration, so protolens no longer ships a Neovim config, and the recipe loses `withNeovim`, `withBuf`, the `neovim` and `buf` inputs and the wrapper.
