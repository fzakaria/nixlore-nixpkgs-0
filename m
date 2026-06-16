From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Tue, 16 Jun 2026 00:35:02 +0000
Message-ID: <521906.c4713744222@nixpkgs.nixlore.dev>
In-Reply-To: <521906@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#issuecomment-4713744222
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--generate-lockfile` and the npmDepsHash refresh are mutually exclusive
> in a single nix-update pass, so the ui subpackage hash was never
> updated.

Oh, someone else noticed this! I fixed this in nix-update (https://github.com/Mic92/nix-update/pull/598, first present in v1.15.1), so you can undo your workaround if you want.
