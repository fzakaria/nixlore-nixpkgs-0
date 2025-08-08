From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] matrix-authentication-service: 0.19.0 -> 0.20.0
Date: Fri, 08 Aug 2025 20:30:33 +0000
Message-ID: <431676.c3169215127@nixpkgs.nixlore.dev>
In-Reply-To: <431676@nixpkgs.nixlore.dev>
References: <431676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431676#issuecomment-3169215127
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I didn't anticipate that merging this PR would trigger a conflict with your PR.

Don't worry, that's to be expected, I'll have to rebase it directly before the merge in any case (was the same with original treewide).

edit to clarify: `useFetchCargoVendor` is almost always directly adjacent to `cargoHash`, almost all update commits to Rust packages touch `cargoHash`, thus leading to the conflict
