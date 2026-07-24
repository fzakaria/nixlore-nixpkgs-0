From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build on aarch64-darwin
Date: Fri, 24 Jul 2026 01:10:54 +0000
Message-ID: <541557.c5065103154@nixpkgs.nixlore.dev>
In-Reply-To: <541557@nixpkgs.nixlore.dev>
References: <541557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541557#issuecomment-5065103154
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds are you setting the sandboxing policy to `relaxed` or completely disabling it? I can reproduce the exact error you're seeing with `nix build .#verible --option sandbox true --rebuild` (or `relaxed`) but not with the sandbox disabled.
