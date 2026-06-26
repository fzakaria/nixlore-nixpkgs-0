From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: keep denort in a separate output
Date: Fri, 26 Jun 2026 07:28:49 +0000
Message-ID: <534873.r4577540055@nixpkgs.nixlore.dev>
In-Reply-To: <534873@nixpkgs.nixlore.dev>
References: <534873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534873#pullrequestreview-4577540055
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Review breakages look like they're pre-existing.
LGTM

@Mynacol to use it youd just do `pkgs.deno.denort` or with flake-ie syntax you can get to it with `nixpkgs#deno^denort`

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
