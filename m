From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-10
Date: Sun, 11 Jan 2026 14:48:04 +0000
Message-ID: <478858.c3734669679@nixpkgs.nixlore.dev>
In-Reply-To: <478858@nixpkgs.nixlore.dev>
References: <478858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478858#issuecomment-3734669679
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no point in putting the diff of some downstream software into nixpkgs.

I don't know if I'm misunderstanding things so please correct me if I'm wrong, but I'm talking about including this information in the commit message, which is something [`nix-update` already does](https://github.com/Mic92/nix-update/blob/3ea1cb1a92b801dea7419505c918116b5ef0fd49/nix_update/__init__.py#L257) (both for [stable and unstable releases](https://github.com/Mic92/nix-update/blob/3ea1cb1a92b801dea7419505c918116b5ef0fd49/nix_update/diff_urls.py#L75)).
