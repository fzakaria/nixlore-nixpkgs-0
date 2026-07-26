From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Sun, 26 Jul 2026 16:14:17 +0000
Message-ID: <530282.c5084305028@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#issuecomment-5084305028
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New patch moves `vim-classic` to `pkgs/by-name/vi/vim-classic`.  
The package provides `vimClassicPackages.tui`, later we can add `vimClassicPackages.full`.  
Default package for `vim-classic` is `vimClassicPackages.tui`.
