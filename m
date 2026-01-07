From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Modules.meson-python: prepare for structuredAttrs
Date: Wed, 07 Jan 2026 20:06:24 +0000
Message-ID: <474130.c3720583724@nixpkgs.nixlore.dev>
In-Reply-To: <474130@nixpkgs.nixlore.dev>
References: <474130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474130#issuecomment-3720583724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this hook borrows from pkgs/by-name/me/meson/setup-hook.sh; the meson hook itself was made compatible with structuredAttrs [here](https://github.com/NixOS/nixpkgs/pull/318614/changes/55933d9bf6e62232eb48cbf08620f22cb7658b61).
> 
> i don't know enough about structuredAttrs to say if your approach here is "correct" or not. my intuition would be to track the original `meson` setup-hook as close as possible though

Agreed. All the setup hooks should follow the same `concatTo flagsArray ...` pattern.
