From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 8.0.2 -> 8.0.3
Date: Thu, 05 Mar 2026 13:51:23 +0000
Message-ID: <496879.c4005203113@nixpkgs.nixlore.dev>
In-Reply-To: <496879@nixpkgs.nixlore.dev>
References: <496879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496879#issuecomment-4005203113
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually built and tested the binary. The [diff](https://github.com/zotero/zotero/compare/8.0.2...8.0.3) also shows only small changes, and crucially none to NPM dependencies (hence the npm dep hashes stay the same).
If the [build](https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/22720954903) succeeds for all the platforms, we can merge this.
Edit: the aarch64-darwin variant has to compile Firefox from source – I don't wait for that. The others (including x86-64_linux) built successfully.
