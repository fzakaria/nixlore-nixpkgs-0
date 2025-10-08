From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 13:32:32 +0000
Message-ID: <449868.c3381573245@nixpkgs.nixlore.dev>
In-Reply-To: <449868@nixpkgs.nixlore.dev>
References: <449868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449868#issuecomment-3381573245
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449868`
Commit: [`dd74a83d027460be9edb968c9fa56da971c31d6d`](https://github.com/NixOS/nixpkgs/commit/dd74a83d027460be9edb968c9fa56da971c31d6d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd74a83d027460be9edb968c9fa56da971c31d6d..pull/449868/head))
Merge: [`b23a589220ced36de4061461e7fd136870d3dcda`](https://github.com/NixOS/nixpkgs/commit/b23a589220ced36de4061461e7fd136870d3dcda)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18346127756

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lmms

---

Error logs: `x86_64-linux`

lmms
<pre>* Stk Mallets                 : not found, please install libstk0-dev (or similar) ;if you require the Mallets instrument
* VST-instrument hoster       : not found, please install (lib)wine-dev (or similar) - 64 bit systems additionally need gcc-multilib and g++-multilib
* VST-effect hoster           : not found, please install (lib)wine-dev (or similar) - 64 bit systems additionally need gcc-multilib and g++-multilib
* CALF LADSPA plugins         : OK
* CAPS LADSPA plugins         : OK
* CMT LADSPA plugins          : OK
* TAP LADSPA plugins          : OK
* SWH LADSPA plugins          : OK
* GIG player                  : OK

-----------------------------------------------------------------
IMPORTANT:
after installing missing packages, remove CMakeCache.txt before
running cmake again!
-----------------------------------------------------------------

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
