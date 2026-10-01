From: "skvadrik" <skvadrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: detect systemd-run version
Date: Thu, 01 Oct 2026 21:05:47 +0000
Message-ID: <569087.r5385510960@nixpkgs.nixlore.dev>
In-Reply-To: <569087@nixpkgs.nixlore.dev>
References: <569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569087#pullrequestreview-5385510960
X-GitHub-Login: skvadrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the fix on my system with `nixos-rebuild --install-bootloader boot -I nixpkgs=https://github.com/thiagokokada/nixpkgs/archive/refs/heads/nixos-rebuild-check-systemd-run-version.tar.gz` (failed before the patch, succeeds after the patch).

Reviewed-by: skvadrik <skvadrik@users.noreply.github.com>
