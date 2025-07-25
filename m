From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Fri, 25 Jul 2025 20:37:26 +0000
Message-ID: <428430.c3120274896@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3120274896
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also I don't want to know what happens if a derivation with `{ NIX_CFLAGS_LINK = "foo"; }` is overridden to `{ NIX_CFLAGS_LINK = "foo"; env.NIX_CFLAGS_LINK = "foo -static"; }`
