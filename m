From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sun, 17 May 2026 16:32:47 +0000
Message-ID: <509697.c4471409537@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4471409537
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change means we should bump minimum supported nix version inside Nixpkgs, right? Today its 2.18

Not yet, the nix PR maintains the old behavior for derivations without a `.devShell` attribute. However, since it's an experimental feature, we may opt to just call that a "grace period" and remove it in the future.
