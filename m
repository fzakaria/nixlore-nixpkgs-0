From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Tue, 10 Mar 2026 22:23:45 +0000
Message-ID: <492341.c4034854434@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4034854434
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492341`
Commit: [`c705dd4e7976cd6a95a6400dbc10e79957c92bbf`](https://github.com/NixOS/nixpkgs/commit/c705dd4e7976cd6a95a6400dbc10e79957c92bbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c705dd4e7976cd6a95a6400dbc10e79957c92bbf..pull/492341/head))
Merge: [`1f4f964ac7cc665279e08d0be3e2776c8e282348`](https://github.com/NixOS/nixpkgs/commit/1f4f964ac7cc665279e08d0be3e2776c8e282348)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22926642558

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- cliairplay

  :white_check_mark: 5 packages built:

- libraop
- music-assistant
- music-assistant.dist
- shairport-sync
- shairport-sync-airplay2

---

Error logs: `x86_64-linux`

cliairplay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wdlijhz1xqggixb0bwjx5lmqhv9s5n7b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/56knchikkkiq3ksj4xz9aj0ics8qxfq2-gettext-0.25.patch
patching file configure.ac
patch: **** malformed patch at line 13:  OWNTONE_FUNC_REQUIRE([COMMON], [GNU libunistring], [LIBUNISTRING], [unistring],
</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- cliairplay

  :white_check_mark: 5 packages built:

- libraop
- music-assistant
- music-assistant.dist
- shairport-sync
- shairport-sync-airplay2

---

Error logs: `aarch64-linux`

cliairplay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wdlijhz1xqggixb0bwjx5lmqhv9s5n7b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/56knchikkkiq3ksj4xz9aj0ics8qxfq2-gettext-0.25.patch
patching file configure.ac
patch: **** malformed patch at line 13:  OWNTONE_FUNC_REQUIRE([COMMON], [GNU libunistring], [LIBUNISTRING], [unistring],
</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cliairplay

  :white_check_mark: 3 packages built:

- libraop
- music-assistant
- music-assistant.dist

---

Error logs: `x86_64-darwin`

cliairplay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wdlijhz1xqggixb0bwjx5lmqhv9s5n7b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/56knchikkkiq3ksj4xz9aj0ics8qxfq2-gettext-0.25.patch
patching file configure.ac
patch: **** malformed patch at line 13:  OWNTONE_FUNC_REQUIRE([COMMON], [GNU libunistring], [LIBUNISTRING], [unistring],
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cliairplay

  :white_check_mark: 1 package built:

- libraop

---

Error logs: `aarch64-darwin`

cliairplay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wdlijhz1xqggixb0bwjx5lmqhv9s5n7b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/56knchikkkiq3ksj4xz9aj0ics8qxfq2-gettext-0.25.patch
patching file configure.ac
patch: **** malformed patch at line 13:  OWNTONE_FUNC_REQUIRE([COMMON], [GNU libunistring], [LIBUNISTRING], [unistring],
</pre>
