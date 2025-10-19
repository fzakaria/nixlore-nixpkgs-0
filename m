From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: remove file, move warning to `rename.nix`
Date: Sun, 19 Oct 2025 14:47:34 +0000
Message-ID: <453520.r3354555952@nixpkgs.nixlore.dev>
In-Reply-To: <453520@nixpkgs.nixlore.dev>
References: <453520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453520#pullrequestreview-3354555952
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we can just drop the error? We at least nominally only keep package aliases around for a few versions and anyone using this module has had an error for years now.

But LGTM, will merge regardless (ping me if I forget) :)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
