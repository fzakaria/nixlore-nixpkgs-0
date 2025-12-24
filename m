From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pdf2djvu: drop
Date: Wed, 24 Dec 2025 20:23:50 +0000
Message-ID: <469344.r3611544512@nixpkgs.nixlore.dev>
In-Reply-To: <469344@nixpkgs.nixlore.dev>
References: <469344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469344#pullrequestreview-3611544512
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is not a breaking change, because the package has been broken for the entirety of the 25.11 release: https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/pdf2djvu.x86_64-darwin/all https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/pdf2djvu.aarch64-darwin/all https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.pdf2djvu.aarch64-linux/all https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.pdf2djvu.x86_64-linux/all.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
