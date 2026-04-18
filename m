From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gst-thumbnailers: 1.0.alpha.1 -> 1.0.0; several improvements
Date: Sat, 18 Apr 2026 16:01:49 +0000
Message-ID: <505128.c4274058210@nixpkgs.nixlore.dev>
In-Reply-To: <505128@nixpkgs.nixlore.dev>
References: <505128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505128#issuecomment-4274058210
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce the build failure. Maybe bwrap doesn't play well with the GHA environment? OfBorg was happy ([`x86_64-linux`](https://github.com/NixOS/nixpkgs/runs/69273078153), [`aarch64-linux`](https://github.com/NixOS/nixpkgs/runs/69318535097)).

Rebased on `master` and enabled `strictDeps` and `__structuredAttrs` so that we have something to cherry-pick in #503509.
