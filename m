From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: flake repl: resolve flake url with `nix flake metadata`
Date: Wed, 29 Jul 2026 15:00:41 +0000
Message-ID: <546840.r4809753883@nixpkgs.nixlore.dev>
In-Reply-To: <546840@nixpkgs.nixlore.dev>
References: <546840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546840#pullrequestreview-4809753883
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a minor change to reuse the existing `flake_path` instead of introducing another one (I think this will be easier to debug in case things goes wrong).
