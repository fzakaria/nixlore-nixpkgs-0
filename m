From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:31:31 +0000
Message-ID: <497465.c4167842834@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4167842834
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added in the current single-commit branch: `passthru.updateScript = nix-update-script { extraArgs = [ "--subpackage" "node_modules" ]; };` in `pkgs/by-name/t3/t3code/package.nix` (currently around lines 232-237 on `5a8ec7a38999`).
