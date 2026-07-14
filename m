From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv.tests.mpv-scripts-should-not-collide: unbreak
Date: Tue, 14 Jul 2026 14:42:45 +0000
Message-ID: <541816.c4970476502@nixpkgs.nixlore.dev>
In-Reply-To: <541816@nixpkgs.nixlore.dev>
References: <541816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541816#issuecomment-4970476502
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541816 --package mpv.tests.mpv-scripts-should-not-collide`
Commit: `79806477f882fabea086337bc578f0885311bc1f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mpv.tests.mpv-scripts-should-not-collide

---

Error logs: `x86_64-linux`

mpv.tests.mpv-scripts-should-not-collide
<pre>structuredAttrs is enabled
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/1dsqhb8q9qc1vsjf9pq7baydnc3h4v1x-mpv-thumbnail-script-0.5.4/share/mpv/scripts/mpv_thumbnail_script_server.lua&#x27; and
  `/nix/store/3yaa9nxyxnhrlzcm1yh61igjxzynpgzx-mpv-osc-tethys-0-unstable-2024-08-19/share/mpv/scripts/mpv_thumbnail_script_server.lua&#x27;
hint: this may be caused by two different versions of the same package in buildEnv&#x27;s `paths` parameter
hint: `pkgs.nix-diff` can be used to compare derivations</pre>
