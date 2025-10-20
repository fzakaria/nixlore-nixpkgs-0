From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: fix nodeRuntimes option
Date: Mon, 20 Oct 2025 11:47:18 +0000
Message-ID: <435476.c3421737090@nixpkgs.nixlore.dev>
In-Reply-To: <435476@nixpkgs.nixlore.dev>
References: <435476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435476#issuecomment-3421737090
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refactor in https://github.com/NixOS/nixpkgs/pull/428418 still suffers from the same bug. This PR is still relevant and we've already dropped this override in `nix-darwin`.

@spencerjanssen, could you please rebase this on master. Ping me afterwards and I'll find someone with commit access.
