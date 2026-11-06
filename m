From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] framework-tool: add missing system libs
Date: Fri, 06 Nov 2026 00:06:30 +0000
Message-ID: <583808.c6672874343@nixpkgs.nixlore.dev>
In-Reply-To: <583808@nixpkgs.nixlore.dev>
References: <583808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583808#issuecomment-6672874343
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ldd still doesn't show libgit2 though?

Oh it is a build time dependency. Probably should go in nativeBuildInputs, but doesn't matter really much here (and libgit2-sys is unlikely to handle pkg-config and <prefix>-pkg-config well)
