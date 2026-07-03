From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 23:45:59 +0000
Message-ID: <538143.c4879888883@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#issuecomment-4879888883
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru definitely shouldn't warn in this case IMO, see e.g. the (ab)use of `mesa.platforms` and `mesa.driverLink` in nixpkgs.

But the whole point of this function is to warn except for `nix search`, right? If a package is deprecated then these should warn too.

cc @keysmashes?
