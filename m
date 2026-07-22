From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Wed, 22 Jul 2026 20:36:21 +0000
Message-ID: <542537.c5051212737@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5051212737
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542537`
Commit: `2148a983b25d59e65c39972e9fa31dc6573aa200`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- ioquake3
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

ioquake3
<pre>-- Installing: /nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/baseq3/qagame.dylib
-- Installing: /nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/baseq3/ui.dylib
-- Installing: /nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/cgame.dylib
-- Installing: /nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/qagame.dylib
-- Installing: /nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/missionpack/ui.dylib

Builder called die: Cannot wrap &#x27;/nix/store/xxprq4wp8y2c2d6lchv5ixjyv75gszas-ioquake3-0-unstable-2026-07-09/share/ioquake3/ioquake3&#x27; because it does not exist
Backtrace:
10 assertExecutable /nix/store/9wxmvdw6rr3l15j5xlzypq7kv8wqmli2-make-binary-wrapper-hook/nix-support/setup-hook
49 makeBinaryWrapper /nix/store/9wxmvdw6rr3l15j5xlzypq7kv8wqmli2-make-binary-wrapper-hook/nix-support/setup-hook
42 makeWrapper /nix/store/9wxmvdw6rr3l15j5xlzypq7kv8wqmli2-make-binary-wrapper-hook/nix-support/setup-hook
275 _callImplicitHook /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
289 _eval /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
228 runHook /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
1618 installPhase /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
1778 runPhase /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
1833 genericBuild /nix/store/gs21ilc9w0d0i8fifn7sgq6vhl9pjqa7-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
