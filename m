From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright: 1.57.0 -> 1.58.2
Date: Tue, 10 Mar 2026 17:17:25 +0000
Message-ID: <498142.c4033120475@nixpkgs.nixlore.dev>
In-Reply-To: <498142@nixpkgs.nixlore.dev>
References: <498142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498142#issuecomment-4033120475
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the actual `chromium.nix` and `chromium-headless-shell.nix` URLs are still wrong.
See https://github.com/pietdevries94/playwright-web-flake/pull/21 (playwright-web-flake is a flake for maintaining multiple versions of playwright based on the nixpkgs code) and https://github.com/microsoft/playwright/blob/0154add/packages/playwright-core/src/server/registry/index.ts#L142-L453.
