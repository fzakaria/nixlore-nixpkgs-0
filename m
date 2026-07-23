From: "klof44" <klof44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: 0.24.5 -> 0.26.0
Date: Thu, 23 Jul 2026 17:47:50 +0000
Message-ID: <544340.c5061581303@nixpkgs.nixlore.dev>
In-Reply-To: <544340@nixpkgs.nixlore.dev>
References: <544340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544340#issuecomment-5061581303
X-GitHub-Login: klof44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this version introduces breaking changes and is incompatible with the current [NixOS module](https://github.com/staticdev/nixpkgs/blob/auto-update/slskd-0.26.0/nixos/modules/services/web-apps/slskd.nix)  (see [slskd/1672](https://github.com/slskd/slskd/pull/1672)). Looks like the options just need to be shuffled around to fit the new configuration syntax.
