From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages.teal-language-server: 0.0.5-1-main -> 0.1.1-1
Date: Mon, 02 Mar 2026 22:28:03 +0000
Message-ID: <494596.c3987303040@nixpkgs.nixlore.dev>
In-Reply-To: <494596@nixpkgs.nixlore.dev>
References: <494596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494596#issuecomment-3987303040
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't error anymore, but running `teal-language-server` now just exits immediately with `exit=0`. I suppose version 0.1.1 is not compatible with the `ltreesitter` package yet. We'll probably have to wait for [1.0.2-pre-1](https://github.com/teal-language/teal-language-server/releases/tag/0.1.2-pre-1) to be released.
