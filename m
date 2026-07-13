From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clavy: init at 0.1.1
Date: Mon, 13 Jul 2026 03:17:21 +0000
Message-ID: <508647.r4681535346@nixpkgs.nixlore.dev>
In-Reply-To: <508647@nixpkgs.nixlore.dev>
References: <508647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508647#pullrequestreview-4681535346
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I've pushed the 0.1.0 -> 0.1.1 bump on top. Two suggestions for a follow-up (not blocking this merge): consider adding `versionCheckHook` to catch version mismatches at build time, and `passthru.updateScript = nix-update-script { };` so r-ryantm can auto-update this package. Happy to open a follow-up PR myself if you'd prefer.

Reviewed-by: Br1ght0ne <Br1ght0ne@users.noreply.github.com>
