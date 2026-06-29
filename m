From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.61 -> 1.0.73
Date: Mon, 29 Jun 2026 05:29:30 +0000
Message-ID: <534884.c4829272929@nixpkgs.nixlore.dev>
In-Reply-To: <534884@nixpkgs.nixlore.dev>
References: <534884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534884#issuecomment-4829272929
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the same issue locally.
I suspected it was caused by https://github.com/misumisumi/nixpkgs/blob/85aceebe3dea9d185f381f816eede7f6978b232b/pkgs/by-name/gi/github-copilot-cli/package.nix#L44
so I tried enabling it on macOS, but it failed to build with an error.
Since the build derivation hasn't been modified, this issue may have existed all along. If there are no functional problems, it might be fine to leave it as-is for now.
