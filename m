From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Thu, 21 Aug 2025 08:13:31 +0000
Message-ID: <430864.c3209492777@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#issuecomment-3209492777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.buildFHSEnv.libtinfo` fails to build ncurses, because of dangling symlinks. You might wanna look into this as well?
