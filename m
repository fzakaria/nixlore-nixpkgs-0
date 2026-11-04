From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix forced system sqlite
Date: Wed, 04 Nov 2026 15:08:37 +0000
Message-ID: <582859.c6634178361@nixpkgs.nixlore.dev>
In-Reply-To: <582859@nixpkgs.nixlore.dev>
References: <582859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582859#issuecomment-6634178361
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You either need to build it on top of staging next, or add the equivalent environment variables that are on staging-next that force it. https://hydra.nixos.org/build/351941569
