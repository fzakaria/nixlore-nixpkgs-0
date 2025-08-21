From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn: 3.14.29 -> 3.14.34
Date: Thu, 21 Aug 2025 03:01:50 +0000
Message-ID: <427151.c3208833819@nixpkgs.nixlore.dev>
In-Reply-To: <427151@nixpkgs.nixlore.dev>
References: <427151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427151#issuecomment-3208833819
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ivpn-ui`: It looks like it mistook its own PRs as already updating ivpn-ui? No idea why though.

https://r.ryantm.com/log/ivpn-ui/2025-08-18.log

I think the way the current auto-update works, it'll always make PRs that need to be merged at the same time because they share the same source but have different `vendorHash`es. Is it allowed for an `updateScript` to update several packages at once / could it be joined into one update PR?
