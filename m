From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] fetchPnpmDeps: add fetcherVersion 5
Date: Fri, 23 Oct 2026 09:00:49 +0000
Message-ID: <577718.c6361333559@nixpkgs.nixlore.dev>
In-Reply-To: <577718@nixpkgs.nixlore.dev>
References: <577718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577718#issuecomment-6361333559
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bigger diff between the unstable and stable commits is mostly caused by intentionally not backporting these PRs:
- https://github.com/NixOS/nixpkgs/pull/523933: breaking change
- https://github.com/NixOS/nixpkgs/pull/538919: the issue this fixed only exists on unstable
