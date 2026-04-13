From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: fix build with GCC 15
Date: Mon, 13 Apr 2026 09:30:22 +0000
Message-ID: <509119.r4097699829@nixpkgs.nixlore.dev>
In-Reply-To: <509119@nixpkgs.nixlore.dev>
References: <509119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509119#pullrequestreview-4097699829
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we only add -std flags if the fix is non trivial as per https://github.com/NixOS/nixpkgs/issues/475479.

From [the logs](https://hydra.nixos.org/build/324339300/nixlog/4) it seems that a patch would be better.
