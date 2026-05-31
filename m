From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: support structuredAttrs
Date: Sun, 31 May 2026 10:23:46 +0000
Message-ID: <526277.c4586408418@nixpkgs.nixlore.dev>
In-Reply-To: <526277@nixpkgs.nixlore.dev>
References: <526277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526277#issuecomment-4586408418
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to include a test, does anyone know where this hook's tests live?

~~Drafting for now as the fix may be incomplete: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3330046882~~

EDIT: I couldn't find any existing qt hook tests, so I added passthru tests and exposed them to the top-level in `pkgs/test/default.nix`.
