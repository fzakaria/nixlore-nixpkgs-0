From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 10:03:06 +0000
Message-ID: <569770.r5488519608@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#pullrequestreview-5488519608
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The naming of both packages doesn't follow the naming scheme (https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming). The should be called `opencode{,-desktop}_2`.

> This packages OpenCode v2 separately so users can test side-by-side without disturbing existing opencode v1 setups or Home Manager configurations.

I don't think this is the case here. But also not really necessary, since the support for having both version installed was also dropped upstream (see first paragraph: https://opencode.ai/v2/docs/migrate-v1/). Optimally, v2 is compatible with the current home-manager module.
