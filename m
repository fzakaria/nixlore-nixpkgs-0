From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Tue, 23 Jun 2026 04:53:26 +0000
Message-ID: <532397.c4775697060@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#issuecomment-4775697060
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532397`
Commit: `a1aefe06c859d8ca4f9d04369955f884bb9a56ff`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xquartz

  :white_check_mark: 9 packages built:

- xdummy
- xf86-input-void
- xf86-video-dummy
- xf86-video-nested
- xf86-video-suncg6
- xf86-video-sunffb
- xf86-video-sunleo
- xinit
- xorg-server

---

xquartz
<pre>Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
substituteStream() in derivation xquartz-21.1.23: ERROR: pattern bindir=/nix/store/v5y9ywr7dvcqnvgm4c7fn5w0px4zyd5v-xinit-1.4.4/bin doesn&#x27;t match anything in file &#x27;/nix/store/7bz21nhvw1saxg4z8h71p56m9b0m8dyn-xquartz-21.1.23/bin/startx&#x27;</pre>
