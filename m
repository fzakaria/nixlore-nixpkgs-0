From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 15:53:26 +0000
Message-ID: <425126.c3070098801@nixpkgs.nixlore.dev>
In-Reply-To: <425126@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126#issuecomment-3070098801
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably just disable checks instead of marking broken? Think it was just `broken` by adding the checkPhase recently.
