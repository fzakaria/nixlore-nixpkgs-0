From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: update pnpm.fetchDeps hash
Date: Wed, 30 Jul 2025 19:13:43 +0000
Message-ID: <426407.c3137534864@nixpkgs.nixlore.dev>
In-Reply-To: <426407@nixpkgs.nixlore.dev>
References: <426407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3137534864
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this package works master, if we want this PR you could give it a more generic name, like `renovate: update pnpm.fetchDeps hash`?

The darwin failure is interesting, but I don't have a darwin machine. Both the linux and darwin builds started failing at the same time, maybe there was some darwin specific breaking change in that staging-next merge?
