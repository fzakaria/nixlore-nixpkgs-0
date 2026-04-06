From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: 0.29.1 -> 0.31.0
Date: Mon, 06 Apr 2026 16:17:32 +0000
Message-ID: <505090.c4193421822@nixpkgs.nixlore.dev>
In-Reply-To: <505090@nixpkgs.nixlore.dev>
References: <505090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505090#issuecomment-4193421822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am still struggling with getting buildGoModule.proxyVendor = false to work.

If the files require a case sensitive file system there is not much you can do.

> I could not find a prefetch for pnpm dependencies therefore the update script was removed

Did you try using nix-update?
