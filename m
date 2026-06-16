From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 16 Jun 2026 16:28:00 +0000
Message-ID: <524473.c4721008553@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#issuecomment-4721008553
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 1.8.0 and kept the requested branch shape: `maintainers: add crmne` remains separate, and the package update is a single `hyprmoncfg: init at 1.8.0` commit.

I rechecked the review items while updating: `buildGoModule`, `env.CGO_ENABLED = 0`, `ldflags`, `buildinfo.Commit=0000000`, `${finalAttrs.src.tag}` changelog, `versionCheckHook`, and `passthru.updateScript = nix-update-script { };` are all present. Local Docker Nix build passes, and the PR checks are green.
