From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 14:11:13 +0000
Message-ID: <462933.c3552913934@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3552913934
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it failed to build on aarch64-darwin In that ci run: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/19473778471/job/55728068025#step:6:1637

Same for x86_64-darwin: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/19473778471/job/55728068096#step:6:1392
