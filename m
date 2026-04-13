From: "ikselven" <ikselven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mise has a local settings bypass config trust checks
Date: Mon, 13 Apr 2026 08:22:47 +0000
Message-ID: <507882.c4234903175@nixpkgs.nixlore.dev>
In-Reply-To: <507882@nixpkgs.nixlore.dev>
References: <507882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507882#issuecomment-4234903175
X-GitHub-Login: ikselven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should not have been closed, since the security issue still hasn't been addressed by mise. The PoC mentioned in https://github.com/jdx/mise/security/advisories/GHSA-436v-8fw5-4mj8 still leads to a trust settings bypass when run with mise `2026.4.10` (which is the current version as of writing).
