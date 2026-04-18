From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Sat, 18 Apr 2026 16:46:08 +0000
Message-ID: <496916.c4274134152@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#issuecomment-4274134152
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496916 --additional-package nixosTests.firefly-iii`
Commit: `20a971a14bfe7c480652695c1a6a96914114e488`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- firefly-iii
- nixosTests.firefly-iii

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- firefly-iii
- nixosTests.firefly-iii

---

Error logs: `x86_64-linux`

firefly-iii
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/k8053nky8382p8iqnbga088ribk6bw6k-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/69n2bqyp9k1i10p6zbvfj19wj9mk4s00-firefly-iii-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/69n2bqyp9k1i10p6zbvfj19wj9mk4s00-firefly-iii-npm-deps
Installing dependencies
/nix/store/p93bdkkxs3r03jrgqhxcqdriszn1sq1l-npm-config-hook/nix-support/setup-hook: line 125: npm: command not found

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

---

Error logs: `aarch64-linux`

firefly-iii
<pre>copying path &#x27;/nix/store/i5hd4vkiw92pwnah6ynywmrslmns0rh8-nodejs-slim-24.14.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/k8053nky8382p8iqnbga088ribk6bw6k-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/69n2bqyp9k1i10p6zbvfj19wj9mk4s00-firefly-iii-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/69n2bqyp9k1i10p6zbvfj19wj9mk4s00-firefly-iii-npm-deps
Installing dependencies
/nix/store/svky6zfz49hpfcx4cr35gv25pma36pyc-npm-config-hook/nix-support/setup-hook: line 125: npm: command not found

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
