From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: add philiptaron as maintainer
Date: Thu, 28 Aug 2025 13:24:10 +0000
Message-ID: <435405.c3233495464@nixpkgs.nixlore.dev>
In-Reply-To: <435405@nixpkgs.nixlore.dev>
References: <435405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435405#issuecomment-3233495464
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But kernel is provided impurely in our case, so the failures don't say that much.

Yes, the kernel's always provided impurely except in the nixos tests, which then in turn have the host OS provided impurely; implications of trusting trust, etc etc etc.

Makes these sorts of kernel regressions (which [tailscale has found before](https://github.com/tailscale/tailscale/issues/13863) and [K900 has fixed before](https://github.com/NixOS/nixpkgs/pull/350500)) rather irritating.
