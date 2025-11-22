From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 22 Nov 2025 10:03:01 +0000
Message-ID: <439258.c3566380637@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3566380637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _almost_ have a fix for the `hashable` `dontCheck`, I'm just missing the spoons to fix that up rn (and I'm unsure if upstream would even accept it, given their responses on the bug report…)

I'm fine with this being a follow up.

> All the `crypton`-related `dontCheck`s are quite unfortunate indeed though.

I think we'll just have to accept this for now. crypton's tests have been plagued by various issues even on something as mundane as aarch64… I'm not sure if there's a good way to make this more transparent to users, but oh well.
