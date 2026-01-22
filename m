From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/splice.nix: remove special treatment for xorg
Date: Thu, 22 Jan 2026 15:35:46 +0000
Message-ID: <481666.c3785053887@nixpkgs.nixlore.dev>
In-Reply-To: <481666@nixpkgs.nixlore.dev>
References: <481666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481666#issuecomment-3785053887
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked into this PR, but maybe it's not ideal to have 3 copies of all xorg jobs? Example: https://hydra.nixos.org/eval/1822211?filter=libXScrnSaver

All the ones under `xorg` and the ones added here should really be dropped; this PR was just an intermediate PR to make the removal of those in the future easier.

My plan is to remove them step by step; the `xorg` package set could probably already be removed from the Hydra jobs as it doesn't have anything in it that's not already in the top-level.
