From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.26 -> 1.0.51
Date: Sun, 31 May 2026 04:52:48 +0000
Message-ID: <522591.c4585740420@nixpkgs.nixlore.dev>
In-Reply-To: <522591@nixpkgs.nixlore.dev>
References: <522591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522591#issuecomment-4585740420
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with 1.0.40, copilot cli ships `prebuilds/linuxmusl-{x64,arm64}/keytar.node` which could not be resolved by glibc NixOS auto patch-elf. You may consider removing them  in preFixup with `rm -rf "$out"/lib/github-copilot-cli/prebuilds/linuxmusl-*`.

Btw, 1.0.56 is out :smile:
