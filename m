From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafana-alloy: 1.11.3 -> 1.12.2
Date: Mon, 12 Jan 2026 19:35:24 +0000
Message-ID: <477910.c3740179221@nixpkgs.nixlore.dev>
In-Reply-To: <477910@nixpkgs.nixlore.dev>
References: <477910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477910#issuecomment-3740179221
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.12.2 was released in the meantime. I ran `nix-shell maintainers/scripts/update.nix --argstr package grafana-alloy`, and the updater script did not update the `npmDepsHash` line.

The updater script however works if it can find a `npmDeps` in `passthru`, pointing to a call to `fetchNpmDeps`. That's what I changed things to, and now updating to 1.12.2 did work!
