From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootdev-cli : 1.24.0 -> 1.26.0
Date: Tue, 10 Mar 2026 09:17:44 +0000
Message-ID: <498487.c4029837454@nixpkgs.nixlore.dev>
In-Reply-To: <498487@nixpkgs.nixlore.dev>
References: <498487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498487#issuecomment-4029837454
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498487`
Commit: [`2d69362f8a25de46b91c1486a6a30d9b679ca2a2`](https://github.com/NixOS/nixpkgs/commit/2d69362f8a25de46b91c1486a6a30d9b679ca2a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d69362f8a25de46b91c1486a6a30d9b679ca2a2..pull/498487/head))
Merge: [`b9434e4666d1dbc13d576f98fe56515ee8225faa`](https://github.com/NixOS/nixpkgs/commit/b9434e4666d1dbc13d576f98fe56515ee8225faa)

Logs: https://github.com/langsjo/nixpkgs-review-gha/actions/runs/22895152704

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bootdev-cli

---

Error logs: `aarch64-darwin`

bootdev-cli
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./checks
Building subPackage ./client
Building subPackage ./cmd
Building subPackage ./messages
Building subPackage ./render
Building subPackage ./version
buildPhase completed in 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Error: open /nix/build/nix-43605-4122254281/.home/.bootdev.yaml: file exists
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/1ivxcdizyl44ql0hsh50g844f82n643p-bootdev-cli-1.26.0/share/zsh/site-functions/_bootdev&#x27; does not exist or has zero size</pre>
