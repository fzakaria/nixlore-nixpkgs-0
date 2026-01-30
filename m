From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pelican-{panel,wings}: init
Date: Fri, 30 Jan 2026 22:16:14 +0000
Message-ID: <485480.c3826039777@nixpkgs.nixlore.dev>
In-Reply-To: <485480@nixpkgs.nixlore.dev>
References: <485480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485480#issuecomment-3826039777
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485480`
Commit: [`716493faf8b4c578346f180c069487120792f101`](https://github.com/NixOS/nixpkgs/commit/716493faf8b4c578346f180c069487120792f101) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/716493faf8b4c578346f180c069487120792f101..pull/485480/head))
Merge: [`19ad73e7302f5f488c83f6bfee1da31ee7bda5f6`](https://github.com/NixOS/nixpkgs/commit/19ad73e7302f5f488c83f6bfee1da31ee7bda5f6)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/21532098108

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pelican-panel
- pelican-wings

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pelican-panel
- pelican-wings

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pelican-wings

  :white_check_mark: 1 package built:

- pelican-panel

---

Error logs: `x86_64-darwin`

pelican-wings
<pre>unpacking source archive /nix/store/x9awn7p6k9xyqyk14qw24988w6pipsc7-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/pelican-dev/wings/internal/ufs
internal/ufs/file.go:173:21: undefined: unix.O_LARGEFILE
internal/ufs/file.go:179:29: undefined: unix.AT_EMPTY_PATH
internal/ufs/fs_unix.go:165:40: undefined: unix.UTIME_OMIT
internal/ufs/fs_unix.go:769:18: undefined: unix.Openat2
internal/ufs/fs_unix.go:769:45: undefined: unix.OpenHow
internal/ufs/fs_unix.go:776:17: undefined: unix.RESOLVE_BENEATH
internal/ufs/walk_unix.go:225:19: undefined: unix.Getdents
# github.com/pelican-dev/wings/config
config/config.go:823:19: undefined: unix.Openat2
config/config.go:823:53: undefined: unix.OpenHow</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pelican-wings

  :white_check_mark: 1 package built:

- pelican-panel

---

Error logs: `aarch64-darwin`

pelican-wings
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/pelican-dev/wings/internal/ufs
internal/ufs/file.go:173:21: undefined: unix.O_LARGEFILE
internal/ufs/file.go:179:29: undefined: unix.AT_EMPTY_PATH
internal/ufs/fs_unix.go:165:40: undefined: unix.UTIME_OMIT
internal/ufs/fs_unix.go:769:18: undefined: unix.Openat2
internal/ufs/fs_unix.go:769:45: undefined: unix.OpenHow
internal/ufs/fs_unix.go:776:17: undefined: unix.RESOLVE_BENEATH
internal/ufs/walk_unix.go:225:19: undefined: unix.Getdents
# github.com/pelican-dev/wings/config
config/config.go:823:19: undefined: unix.Openat2
config/config.go:823:53: undefined: unix.OpenHow</pre>
