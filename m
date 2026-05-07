From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Thu, 07 May 2026 14:15:56 +0000
Message-ID: <492656.c4397903569@nixpkgs.nixlore.dev>
In-Reply-To: <492656@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#issuecomment-4397903569
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing this PR, it seems that there is some runtime dependency on node being present in PATH, which without happy will hang on launch. Also, happy can't detect claude installed from nixpkgs, and I had to use the `HAPPY_CLAUDE_PATH` env var.
