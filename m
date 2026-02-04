From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lxc-image-metadata: uses deprecated pkgs.system
Date: Wed, 04 Feb 2026 19:47:08 +0000
Message-ID: <487027.c3849415980@nixpkgs.nixlore.dev>
In-Reply-To: <487027@nixpkgs.nixlore.dev>
References: <487027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487027#issuecomment-3849415980
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing - upon further investigation, the lxc-image-metadata.nix module already uses `pkgs.stdenv.hostPlatform.system` in both master and nixos-25.11 branches. The warning appears to be coming from a different source. Apologies for the false report.
