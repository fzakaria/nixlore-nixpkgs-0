From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 09 Jul 2026 11:38:29 +0000
Message-ID: <539913.c4924650529@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4924650529
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539913`
Commit: [`46911f50942dac5efbd0b3c9e8d0c96e60646888`](https://github.com/NixOS/nixpkgs/commit/46911f50942dac5efbd0b3c9e8d0c96e60646888) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46911f50942dac5efbd0b3c9e8d0c96e60646888..pull/539913/head))
Merge: [`999bbae083f849090a4d562678085645a844fbb9`](https://github.com/NixOS/nixpkgs/commit/999bbae083f849090a4d562678085645a844fbb9)

Logs: https://github.com/mrcjkb/nixpkgs-review-gha/actions/runs/29014013310/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)

  :white_check_mark: 9 packages built:

- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole_0_5
- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5
- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- dovecot (dovecot_2_4)
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole (dovecot_pigeonhole_2_4)
- dovecot_pigeonhole_0_5

  :white_check_mark: 6 packages built:

- lua51Packages.json
- luaPackages.json (lua52Packages.json)
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json
