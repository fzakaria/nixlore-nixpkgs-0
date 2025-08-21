From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 21 Aug 2025 15:00:50 +0000
Message-ID: <434941.c3210983743@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3210983743
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, it works if I build it with `nix run` and if I add it to my `home-manager` config, but through `emacs-overlay` they force `xwidgets` disabled by default which should probably change for `darwin`, but that's not an issue for this PR as once I `override` the derivation it works as expected.
