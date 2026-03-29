From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:54:16 +0000
Message-ID: <504078.c4151163556@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151163556
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue exists: [nvim-neotest/neotest#590](https://github.com/nvim-neotest/neotest/issues/590)
> 
> Fix: [nvim-neotest/neotest#594](https://github.com/nvim-neotest/neotest/pull/594)
> 
> Not merged so possibly disable checks?

Disabling checks would result in us shipping a neotest that breaks at runtime.
We should either add the fix as a patch (if it doesn't get merged soon) or mark neotest as broken.
