From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Tue, 17 Feb 2026 15:33:30 +0000
Message-ID: <467929.r3814581692@nixpkgs.nixlore.dev>
In-Reply-To: <467929@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#pullrequestreview-3814581692
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When using `version` (or `src`) from the `let` block, overriding the `version` of the derivation won't propagate to `fetchPnpmDeps`. This is not the case with `finalAttrs`.
