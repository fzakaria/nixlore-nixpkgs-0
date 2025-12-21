From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-online: 24.04.13-2 -> 25.04.8-1
Date: Sun, 21 Dec 2025 13:11:16 +0000
Message-ID: <471360.c3678783846@nixpkgs.nixlore.dev>
In-Reply-To: <471360@nixpkgs.nixlore.dev>
References: <471360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471360#issuecomment-3678783846
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471360`
Commit: `a7c4cbfad76325402f5b2603af3b429aebd18983`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- collabora-online

---

Error logs: `x86_64-linux`

collabora-online
<pre>scripts/build-samples.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
scripts/build-zstd-android.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/build-zstd-ios.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/countries.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
scripts/coverity.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
scripts/extract_translator.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/locorestrings.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
scripts/memoryprofile-cool: interpreter directive changed from &quot;#! /bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/perf-record-stackcollapse: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/profile-cool: interpreter directive changed from &quot;#! /bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/refresh-git-hooks: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/run-wsdunit: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/spellcheck_comments.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
scripts/translator_credits.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/unocommands.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
scripts/untranslated.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
scripts/unused-js-functions.sh: interpreter directive changed from &quot;#! /bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/watchdog-cool: interpreter directive changed from &quot;#! /bin/bash&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash&quot;
scripts/xmldump: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3&quot;
substituteStream() in derivation collabora-online-25.04.8-1: ERROR: pattern /bin/pwd doesn&#x27;t match anything in file &#x27;coolwsd-systemplate-setup&#x27;</pre>
