From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dyalog: 20.0.53963 -> 21.0.55109, fix HTMLRenderer, run mapl from bin/dyalog
Date: Fri, 27 Nov 2026 19:02:29 +0000
Message-ID: <589001.c7226127962@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001#issuecomment-7226127962
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589001 --extra-nixpkgs-config '{dyalog.acceptLicense=true;packageOverrides=pkgs:{dyalog=pkgs.dyalog.override{dotnetSupport=true;sqaplSupport=true;zeroFootprintRideSupport=true;enableDocs=true;};};}' --tests`
Commit: `4f80704f3747b34a11b8c1fb2b086725386c538b`

---
### `aarch64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 1 test built:

- nixpkgs-manual.tests.manpage-urls

  ✅ 2 packages built:

- dyalog
- nixpkgs-manual
