From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-buildx: docker cannot locate docker-buildx binary
Date: Fri, 03 Jul 2026 08:01:27 +0000
Message-ID: <497647.c4874098420@nixpkgs.nixlore.dev>
In-Reply-To: <497647@nixpkgs.nixlore.dev>
References: <497647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497647#issuecomment-4874098420
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [ddev derivation](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/dd/ddev/package.nix) already passes docker-buildx to ddev using the `DOCKER_CLI_PLUGIN_DIRS` env var, same with the Docker derivation itself. What kind of ddev installation are you running?

Edit: it seems there's been a window when this wasn't working, but should be fixed by now: https://github.com/ddev/ddev/issues/8183
