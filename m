From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-* for nix: enable strictDeps, enable structuredAttrs, modernize
Date: Sun, 29 Nov 2026 22:13:16 +0000
Message-ID: <592614.c7263500900@nixpkgs.nixlore.dev>
In-Reply-To: <592614@nixpkgs.nixlore.dev>
References: <592614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592614#issuecomment-7263500900
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592614 --package nixVersions`
Commit: `5f147bc2744064e3ae0b4b00397408d4a6ad1d97`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- nixVersions.nixComponents_2_36.nix-cmd-c
- nixVersions.nixComponents_git.nix-cmd-c
- nixVersions.nixComponents_2_35.nix-cmd-c
- nixVersions.nixComponents_2_34.nix-cmd-c
- nixVersions.nix_2_34

  ✅ 116 packages built:

- nixVersions.nixComponents_2_34.nix-util
- nixVersions.nixComponents_2_34.nix-util-c
- nixVersions.nixComponents_2_34.src
- nixVersions.nixComponents_2_34.nix-util-test-support
- nixVersions.nixComponents_2_34.nix-util-tests
- nixVersions.nixComponents_2_34.nix-external-api-docs
- nixVersions.nixComponents_2_34.nix-nswrapper
- nixVersions.nixComponents_2_34.nix-internal-api-docs
- nixVersions.nixComponents_2_34.nix-store-c
- nixVersions.nixComponents_2_34.nix-store
- nixVersions.nixComponents_2_34.nix-store-test-support
- nixVersions.nixComponents_2_35.nix-external-api-docs
- nixVersions.nixComponents_2_34.nix-fetchers
- nixVersions.nixComponents_2_34.nix-expr
- nixVersions.nixComponents_2_34.nix-expr-c
- nixVersions.nixComponents_2_34.nix-expr-test-support
- nixVersions.nixComponents_2_34.nix-expr-tests
- nixVersions.nixComponents_2_34.nix-flake
- nixVersions.nixComponents_2_35.nix-internal-api-docs
- nixVersions.nixComponents_2_34.nix-store-tests
- nixVersions.nixComponents_2_34.nix-main
- nixVersions.nixComponents_2_34.nix-main-c
- nixVersions.nixComponents_2_35.nix-nswrapper
- nixVersions.nixComponents_2_34.nix-fetchers-c
- nixVersions.nixComponents_2_34.nix-fetchers-tests
- nixVersions.nixComponents_2_35.nix-store
- nixVersions.nixComponents_2_35.nix-store-c
- nixVersions.nixComponents_2_35.nix-util
- nixVersions.nixComponents_2_35.nix-util-c
- nixVersions.nixComponents_2_35.nix-fetchers
- nixVersions.nixComponents_2_35.nix-util-test-support
- nixVersions.nixComponents_2_35.src
- nixVersions.nixComponents_2_35.nix-expr
- nixVersions.nixComponents_2_35.nix-util-tests
- nixVersions.nixComponents_2_36.nix-cmd
- nixVersions.nixComponents_2_36.nix-expr
- nixVersions.nixComponents_2_36.nix-expr-c
- nixVersions.nixComponents_2_36.nix-expr-test-support
- nixVersions.nixComponents_2_36.nix-expr-tests
- nixVersions.nixComponents_2_36.nix-fetchers
- nixVersions.nixComponents_2_36.nix-fetchers-c
- nixVersions.nixComponents_2_36.nix-fetchers-tests
- nixVersions.nixComponents_2_36.nix-flake
- nixVersions.nixComponents_2_36.nix-flake-c
- nixVersions.nixComponents_2_36.nix-flake-tests
- nixVersions.nixComponents_2_36.nix-cli
- nixVersions.nixComponents_2_36.nix-internal-api-docs
- nixVersions.nixComponents_2_36.nix-main
- nixVersions.nixComponents_2_36.nix-main-c
- nixVersions.nixComponents_2_35.nix-store-test-support
- nixVersions.nixComponents_2_35.nix-store-tests
- nixVersions.nixComponents_2_36.nix-store
- nixVersions.nixComponents_2_36.nix-store-c
- nixVersions.nixComponents_2_36.nix-store-test-support
- nixVersions.nixComponents_2_36.nix-store-tests
- nixVersions.nixComponents_2_36.nix-util
- nixVersions.nixComponents_2_36.nix-util-c
- nixVersions.nixComponents_2_36.nix-util-test-support
- nixVersions.nixComponents_2_36.nix-util-tests
- nixVersions.nixComponents_2_36.src
- nixVersions.nixComponents_2_35.nix-main
- nixVersions.nixComponents_2_35.nix-main-c
- nixVersions.nixComponents_2_36.nix-external-api-docs
- nixVersions.nixComponents_git.nix-expr
- nixVersions.nixComponents_git.nix-expr-c
- nixVersions.nixComponents_git.nix-expr-test-support
- nixVersions.nixComponents_git.nix-expr-tests
- nixVersions.nixComponents_git.nix-external-api-docs
- nixVersions.nixComponents_git.nix-fetchers
- nixVersions.nixComponents_2_34.nix-flake-c
- nixVersions.nixComponents_2_34.nix-flake-tests
- nixVersions.nixComponents_git.nix-flake
- nixVersions.nixComponents_git.nix-fetchers-c
- nixVersions.nixComponents_git.nix-fetchers-tests
- nixVersions.nixComponents_2_34.nix-cmd
- nixVersions.nixComponents_git.nix-internal-api-docs
- nixVersions.nixComponents_git.nix-main
- nixVersions.nixComponents_git.nix-cmd
- nixVersions.nixComponents_git.nix-nswrapper
- nixVersions.nixComponents_git.nix-store
- nixVersions.nixComponents_git.nix-store-c
- nixVersions.nixComponents_git.nix-store-test-support
- nixVersions.nixComponents_git.nix-store-tests
- nixVersions.nixComponents_git.nix-util
- nixVersions.nixComponents_git.nix-util-c
- nixVersions.nixComponents_git.nix-util-test-support
- nixVersions.nixComponents_git.nix-util-tests
- nixVersions.nixComponents_git.src
- nixVersions.nixComponents_2_35.nix-flake
- nixVersions.nixComponents_2_35.nix-cmd
- nixVersions.nixComponents_2_34.nix-perl-bindings
- nixVersions.nixComponents_2_35.nix-expr-c
- nixVersions.nixComponents_2_35.nix-fetchers-c
- nixVersions.nixComponents_2_35.nix-flake-c
- nixVersions.nixComponents_2_35.nix-cli
- nixVersions.nixComponents_2_36.nix-nswrapper
- nixVersions.nixComponents_2_35.nix-fetchers-tests
- nixVersions.nixComponents_2_35.nix-expr-test-support
- nixVersions.nixComponents_git.nix-flake-c
- nixVersions.nixComponents_git.nix-flake-tests
- nixVersions.nixComponents_2_34.nix-cli
- nixVersions.nixComponents_git.nix-main-c
- nixVersions.nixComponents_git.nix-cli
- nixVersions.nixComponents_2_35.nix-expr-tests
- nixVersions.nixComponents_2_35.nix-flake-tests
- nixVersions.nixComponents_2_36.nix-manual
- nixVersions.nixComponents_2_35.nix-manual
- nixVersions.nixComponents_git.nix-manual
- nixVersions.nixComponents_2_34.nix-manual
- nixVersions.nixComponents_2_34.nix-functional-tests
- nixVersions.nixComponents_git.nix-functional-tests
- nixVersions.nixComponents_2_36.nix-functional-tests
- nixVersions.nixComponents_2_35.nix-functional-tests
- nixVersions.git
- nixVersions.latest
- nixVersions.stable

---

Error logs: `x86_64-linux`

nixVersions.nixComponents_2_36.nix-cmd-c
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9dh9dsi2scbkmjylx00wh93si6jz8jdi-source
source root is source/./src/libcmd-c
chmod: cannot access &#x27;source/./src/libcmd-c&#x27;: No such file or directory</pre>

nixVersions.nixComponents_git.nix-cmd-c
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/mgrngxv1p5fsgvbkc83qrn9mwshd512r-source
source root is source/./src/libcmd-c
chmod: cannot access &#x27;source/./src/libcmd-c&#x27;: No such file or directory</pre>

nixVersions.nixComponents_2_35.nix-cmd-c
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zqzyaq01d4paz8gp3xnlzldwmagc33qq-source
source root is source/./src/libcmd-c
chmod: cannot access &#x27;source/./src/libcmd-c&#x27;: No such file or directory</pre>

nixVersions.nixComponents_2_34.nix-cmd-c
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jmm4j1jgrcdsgvigsjgsnxg2iz5p1vvm-source
source root is source/./src/libcmd-c
chmod: cannot access &#x27;source/./src/libcmd-c&#x27;: No such file or directory</pre>
