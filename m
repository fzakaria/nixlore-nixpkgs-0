From: "markushauck-otto" <markushauck-otto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.17 -> 2.0.21
Date: Fri, 17 Oct 2025 14:19:29 +0000
Message-ID: <452941.c3415808510@nixpkgs.nixlore.dev>
In-Reply-To: <452941@nixpkgs.nixlore.dev>
References: <452941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452941#issuecomment-3415808510
X-GitHub-Login: markushauck-otto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452941`
Commit: `b04ee9ecaf9db2901c033820b57b55d8b1ce3f0d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- claude-code

  :white_check_mark: 2 packages built:

- tests.pkgs-lib
- vscode-extensions.anthropic.claude-code

---

Error logs: `x86_64-linux`

claude-code
<pre>Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/8mzdhh11qx7rsv4jkyh8gvi3k9vbzrpl-claude-code-2.0.21-npm-deps/package-lock.json
3c3
&lt;   &quot;version&quot;: &quot;2.0.21&quot;,
---
&gt;   &quot;version&quot;: &quot;2.0.15&quot;,
9c9
&lt;       &quot;version&quot;: &quot;2.0.21&quot;,
---
&gt;       &quot;version&quot;: &quot;2.0.15&quot;,

ERROR: npmDepsHash is out of date

The package-lock.json in src is not the same as the in /nix/store/8mzdhh11qx7rsv4jkyh8gvi3k9vbzrpl-claude-code-2.0.21-npm-deps.

To fix the issue:
1. Use `lib.fakeHash` as the npmDepsHash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the npmDepsHash field
</pre>
