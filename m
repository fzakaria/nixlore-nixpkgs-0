From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_7: 7.6.0 -> 7.7.1
Date: Thu, 25 Dec 2025 06:05:44 +0000
Message-ID: <474010.c3690982086@nixpkgs.nixlore.dev>
In-Reply-To: <474010@nixpkgs.nixlore.dev>
References: <474010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474010#issuecomment-3690982086
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474010`
Commit: [`65b29811ae489b7a57c880ebc9d296111ea3ad50`](https://github.com/NixOS/nixpkgs/commit/65b29811ae489b7a57c880ebc9d296111ea3ad50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65b29811ae489b7a57c880ebc9d296111ea3ad50..pull/474010/head))
Merge: [`53b7eef1d777b4a3cc0659694d6528928ff12b82`](https://github.com/NixOS/nixpkgs/commit/53b7eef1d777b4a3cc0659694d6528928ff12b82)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20499279432

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- anytype
- anytype-heart
- bant
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- perf_data_converter
- pomerium
- protoc-gen-js
- verible
- veridian

  :white_check_mark: 1 package built:

- bazel (bazel_7)

---

Error logs: `x86_64-linux`

perf_data_converter
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0h0qpi4gnyizlrgy1da43rmm4s48zhfm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixed output derivation was built for a different bazel version
     got: bazel-7.6.0
expected: bazel-7.7.1</pre>

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- anytype
- anytype-heart
- bant
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- mozc (ibus-engines.mozc)
- mozc-ut (ibus-engines.mozc-ut)
- perf_data_converter
- pomerium
- protoc-gen-js
- verible
- veridian

  :white_check_mark: 1 package built:

- bazel (bazel_7)

---

Error logs: `aarch64-linux`

perf_data_converter
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0h0qpi4gnyizlrgy1da43rmm4s48zhfm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixed output derivation was built for a different bazel version
     got: bazel-7.6.0
expected: bazel-7.7.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- protoc-gen-js

  :white_check_mark: 1 package built:

- bazel (bazel_7)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- protoc-gen-js
- verible

  :white_check_mark: 1 package built:

- bazel (bazel_7)
