From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntsync: new module for improved wine/proton sync compat, enabled by default with Steam
Date: Thu, 14 May 2026 18:42:21 +0000
Message-ID: <516311.c4453679952@nixpkgs.nixlore.dev>
In-Reply-To: <516311@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311#issuecomment-4453679952
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meaning that instead of just having `ntsync.enable = true` or `ntsync.enable = false`, you have `ntsync.enable = "best-effort"` or whatever, which will autoload ntsync _if the user's kernel is compatible_, and then all the modules set that, and the compatibility check is maintained in one place.

So optimally the users wouldn't have to touch this module at all, if your on the latest kernel and got steam enabled you get ntsync installed right?
