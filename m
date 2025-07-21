From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: fix pnpmDeps hash
Date: Mon, 21 Jul 2025 12:34:49 +0000
Message-ID: <427114.c3096565415@nixpkgs.nixlore.dev>
In-Reply-To: <427114@nixpkgs.nixlore.dev>
References: <427114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427114#issuecomment-3096565415
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirmed that this builds on linux for me now, and fails on darwin. I would suggest marking the package as broken on Darwin due to the subsequent prune-related build failure.

Works for me in `aarch64-darwin`.
