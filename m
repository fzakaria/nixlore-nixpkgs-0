From: "wadeduvall" <wadeduvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ltrace
Date: Thu, 01 Jan 2026 22:34:47 +0000
Message-ID: <475879.c3704192740@nixpkgs.nixlore.dev>
In-Reply-To: <475879@nixpkgs.nixlore.dev>
References: <475879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475879#issuecomment-3704192740
X-GitHub-Login: wadeduvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can open a PR with `env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";` but I'm guessing people want to address the underlying issue...
