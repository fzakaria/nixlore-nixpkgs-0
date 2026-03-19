From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 15:11:33 +0000
Message-ID: <501176.c4090830133@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4090830133
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs. Thanks for the contribution!

> I was under the impression that quake106.zip would be cached by Hydra but now I'm not so sure.

Hydra won't cache any package with the 'unfree' license. [Wiki entry](https://wiki.nixos.org/wiki/Unfree_software)

The code looks good to me, but I haven't tested yet with the various source ports in nixpkgs. Do you plan on introducing this as an input in `ironwail`, `quakespasm`, etc.? Glancing at the code it shouldn't be too cumbersome to include. Maybe with a `withShareware ? true` boolean.
