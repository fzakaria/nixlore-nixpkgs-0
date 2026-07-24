From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Fri, 24 Jul 2026 20:22:49 +0000
Message-ID: <545270.c5074031056@nixpkgs.nixlore.dev>
In-Reply-To: <545270@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#issuecomment-5074031056
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libuv` is build-dependency  `neovim-unwrapped`, and my attempt to build neovim statically prompted me to make this PR. One step of many.

As of "dynamically linked modules", I think it should be possible to have "withPackages" to pack all sources together and produce a binary with shared library functionality compiled in. Just a thought.
