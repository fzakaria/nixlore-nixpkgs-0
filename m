From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix-workspace: fix runtime integration and package logging service
Date: Sun, 25 Oct 2026 05:59:44 +0000
Message-ID: <564624.c6394164510@nixpkgs.nixlore.dev>
In-Reply-To: <564624@nixpkgs.nixlore.dev>
References: <564624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564624#issuecomment-6394164510
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR caused the data dir for `selfservice`: `~/.local/share/selfservice` to now be `~/.local/share/.selfservice-wrapped`.

Could this be potentially restored? It's a tad bit annoying having to change my impermanence setup because an executable is now wrapped by Nix.
