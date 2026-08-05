From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nlua: keep the full shebang
Date: Wed, 05 Aug 2026 11:29:37 +0000
Message-ID: <549290.c5191160476@nixpkgs.nixlore.dev>
In-Reply-To: <549290@nixpkgs.nixlore.dev>
References: <549290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549290#issuecomment-5191160476
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it still loads my plugins for some reason :s

it's actually normal, I would need --clean not do it. I run the local tests with `NVIM_APPNAME=madman` to bypass that. Should be good to merge.
