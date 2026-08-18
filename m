From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 00:26:10 +0000
Message-ID: <553735.c5321886033@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5321886033
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming is solvable https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5321389672, open to suggestions

I'm much more interested in maintainers including myself not having to repetitively write `// { default = true ; example = false; }` for each defaultly enabled option or write custom wrappers such as https://github.com/NixOS/nixpkgs/blob/e5bdc4a41d4c072fe1e3787eaa0320a384741d44/nixos/modules/programs/direnv.nix#L9-L15
