From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 12:15:29 +0000
Message-ID: <570837.r5428140961@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#pullrequestreview-5428140961
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Ran into this while cross compiling for my armv7 board. 

Please give me the logs with `--debug`. This definitely should have worked because if `reexec` fails we re-exec in the current version: https://github.com/NixOS/nixpkgs/blob/23c23af477fb49a96dd3dc3db5fa1016e64ca7a5/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py#L69-L80

If this is not working for some reason, we need to figure out why instead of adding yet another workaround.
