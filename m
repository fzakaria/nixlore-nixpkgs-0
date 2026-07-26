From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Startup error when passwordFile is unset
Date: Sun, 26 Jul 2026 11:13:11 +0000
Message-ID: <545905.c5083226607@nixpkgs.nixlore.dev>
In-Reply-To: <545905@nixpkgs.nixlore.dev>
References: <545905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545905#issuecomment-5083226607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failing script starts with `set -o nounset`, which seems to cause the issue. Instead, the variable should be checked with `[[ -n ${PAPERLESS_ADMIN_USER-} ]]` or similar in line 36.

Please open a PR with that, thanks!
