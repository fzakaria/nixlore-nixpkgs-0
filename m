From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Mon, 26 Oct 2026 07:25:42 +0000
Message-ID: <578499.c6410566855@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#issuecomment-6410566855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` and `aarch64-darwin` are building fine, `x86_64-linux` is timing out, I guess too many rebuilds.

e.g.: https://github.com/drupol/nixpkgs-review-gha/actions/runs/40210251807
