From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Mon, 26 Jan 2026 18:32:48 +0000
Message-ID: <483445.c3801093646@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3801093646
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes moving packages from all-packages.nix to pkgs/by-name harder for affected ranges, as it will trigger rebuilds due to the new defaults being applied.

This seems blocking; no rebuilds is one of the indicators that a by-name movement was done correctly. I also really don't want to have by-name movement PRs that need to go through a staging cycle.
