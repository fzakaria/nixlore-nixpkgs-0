From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_39: fix patchdir patch dir
Date: Sun, 15 Mar 2026 21:58:59 +0000
Message-ID: <500068.c4063984580@nixpkgs.nixlore.dev>
In-Reply-To: <500068@nixpkgs.nixlore.dev>
References: <500068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500068#issuecomment-4063984580
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should that be `electron/electron/patches/config.json`, too?

actually, the original `config.json` does not have the `/electron/electron` doubling, which is why the patch failed
