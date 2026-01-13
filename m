From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Tue, 13 Jan 2026 10:21:41 +0000
Message-ID: <478676.c3743512277@nixpkgs.nixlore.dev>
In-Reply-To: <478676@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#issuecomment-3743512277
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jakob1379 I pushed the change to only add those dependencies on linux (hope you don't mind). `makeWrapper` doesn't need to be added since it's already added by `buildNpmPackage` (https://github.com/nixos/nixpkgs/blob/6f8e366ca463af872b35497cf1a614f7742dbadb/pkgs/build-support/node/build-npm-package/hooks/default.nix#L44).

Thanks I did not know that :)
