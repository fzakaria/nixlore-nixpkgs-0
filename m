From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: set user defined NIX_SSHOPTS after SSH_DEFAULT_OPTS in nix-copy-closure
Date: Wed, 19 Nov 2025 20:29:03 +0000
Message-ID: <463281.c3554511234@nixpkgs.nixlore.dev>
In-Reply-To: <463281@nixpkgs.nixlore.dev>
References: <463281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463281#issuecomment-3554511234
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I actually misundertood the issue. It seems the only problem is `nix-copy-closure` and the other commands seems to have the SSH_OPTS in correct order. Let me fix this.
