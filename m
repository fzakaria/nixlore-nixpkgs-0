From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonSchemaCatalogs.tests: hide from search
Date: Sun, 29 Nov 2026 18:19:18 +0000
Message-ID: <594789.c7260389098@nixpkgs.nixlore.dev>
In-Reply-To: <594789@nixpkgs.nixlore.dev>
References: <594789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594789#issuecomment-7260389098
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runing `nix-instantiate --eval --raw --expr "import ./pkgs/top-level/packages-info.nix {}"` and then greping the output, would be bette easyier.
