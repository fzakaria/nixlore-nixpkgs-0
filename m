From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Thu, 02 Apr 2026 18:37:54 +0000
Message-ID: <505505.c4179733399@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4179733399
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shokerplz Thanks for the approval. One additional note: the current package in `nixpkgs` is still at 1.15.1, so the restriction discussed here only becomes outdated once the package is updated to 1.16.1 or later. I am lifting the restriction anyway to make future updates easier.

A proper follow-up would likely also bump `cloudflare-ddns` to 1.16.2 and add the new 1.16.x options to the NixOS module. I am not yet familiar enough with nixpkgs/Nix conventions to do that confidently, but I would be happy to review or test a PR if someone would like to take it on.
