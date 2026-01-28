From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.fzy: simplify checkPhase
Date: Wed, 28 Jan 2026 21:23:14 +0000
Message-ID: <484846.c3814004897@nixpkgs.nixlore.dev>
In-Reply-To: <484846@nixpkgs.nixlore.dev>
References: <484846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484846#issuecomment-3814004897
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/481930/ I've removed the autolaunch of `luarocks test` (for right or wrong reasons, I like the python hook approach) so after staging merge, this PR is going to disable test. We can wait for the staging merge and I can add the bustedCheckHook instead then ?
