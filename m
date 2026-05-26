From: "crmne" <crmne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Tue, 26 May 2026 19:31:17 +0000
Message-ID: <524473.c4547911684@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#issuecomment-4547911684
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the nixpkgs-review failure too. It was one more test helper using `#!/usr/bin/env bash`; the sandboxed build passes locally now with `nix --option sandbox true build .#hyprmoncfg -L`.
