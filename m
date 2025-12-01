From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Some completions are broken since 4.2.0
Date: Mon, 01 Dec 2025 00:30:58 +0000
Message-ID: <462025.c3594037753@nixpkgs.nixlore.dev>
In-Reply-To: <462025@nixpkgs.nixlore.dev>
References: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025#issuecomment-3594037753
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @9ary's comment, this seems to only be an issue with home-manager, which has now been fixed.

> Only home-manager was affected by this, the NixOS module does not need any changes.
> -- https://github.com/nix-community/home-manager/pull/8226#issuecomment-3593369190


I'll close this as a duplicate of the hm issue, but please still comment/reopen if you can reproduce the issue with the NixOS module.
