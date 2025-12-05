From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bytesize: 2.11 -> 2.12
Date: Fri, 05 Dec 2025 01:41:06 +0000
Message-ID: <467965.c3614968999@nixpkgs.nixlore.dev>
In-Reply-To: <467965@nixpkgs.nixlore.dev>
References: <467965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467965#issuecomment-3614968999
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

This is a tiny update to fix C23 compilation by adding a `const` keyword, so given it builds this should have no breakage, especially given `doInstallCheck = true;` is passing. The build failures in the nixpkgs-review seem to be preexisting (due to a lomiri-ui-toolkit breakage or flakiness?)
