From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sat, 20 Dec 2025 12:27:41 +0000
Message-ID: <472287.c3677784018@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3677784018
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective, if the attr is passed to mkDerivation, then I'd default to reading it from `finalAttrs` instead of `args`. I'd need a specific reason _not_ to, rather than a specific reason _to_.

In effect, the attr is already overridable. We're just asking whether _other_ parts of the package should read the original value or the final value.
