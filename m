From: "nickfraser" <nickfraser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hypothesis: update source hash
Date: Sun, 22 Nov 2026 13:19:00 +0000
Message-ID: <591699.c7079721334@nixpkgs.nixlore.dev>
In-Reply-To: <591699@nixpkgs.nixlore.dev>
References: <591699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591699#issuecomment-7079721334
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense - I ran into this issue because I was building an environment with custom `NIX_STORE_DIR` and `NIX_STATE_DIR` directories. So only new/custom builds are affected.

I thought it was worth flagging.
