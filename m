From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: remove in-tree package-lock.json
Date: Tue, 20 Jan 2026 15:33:52 +0000
Message-ID: <481973.r3682820718@nixpkgs.nixlore.dev>
In-Reply-To: <481973@nixpkgs.nixlore.dev>
References: <481973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481973#pullrequestreview-3682820718
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like at one point upstream didn't have a package-lock.json. It does now since https://codeberg.org/anametologin/Krohnkite/commit/3c546f45065d1b47a0ef077446fa04f91f972eaa, so it should be safe to remove.

`npmDepsHash` is reproducible.

Reviewed-by: dramforever <dramforever@users.noreply.github.com>
