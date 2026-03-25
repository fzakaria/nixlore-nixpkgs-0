From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: init at 3.6.1
Date: Wed, 25 Mar 2026 14:02:37 +0000
Message-ID: <503233.c4126861864@nixpkgs.nixlore.dev>
In-Reply-To: <503233@nixpkgs.nixlore.dev>
References: <503233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503233#issuecomment-4126861864
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503233`
Commit: [`b5db99784b57d0f0cad14d4f07d53c404e9bc6f5`](https://github.com/NixOS/nixpkgs/commit/b5db99784b57d0f0cad14d4f07d53c404e9bc6f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5db99784b57d0f0cad14d4f07d53c404e9bc6f5..pull/503233/head))
Merge: [`d27d3fb62a81ff8f8ac17024fb4ca59b3e7963a8`](https://github.com/NixOS/nixpkgs/commit/d27d3fb62a81ff8f8ac17024fb4ca59b3e7963a8)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/23543201259

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- motrix-next

---

Error logs: `x86_64-darwin`

motrix-next
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

/nix/build/nix-25683-3209751868/source
Finished cargoCheckHook
checkPhase completed in 8 minutes 28 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-25683-3209751868/ in /nix/store/zrs8kfdrlxdxaq75w281aqa7ng5ij9h9-motrix-next-3.4.8...
patching script interpreter paths in /nix/store/zrs8kfdrlxdxaq75w281aqa7ng5ij9h9-motrix-next-3.4.8
stripping (with command strip and flags -S) in  /nix/store/zrs8kfdrlxdxaq75w281aqa7ng5ij9h9-motrix-next-3.4.8/Applications
ln: failed to create symbolic link &#x27;/nix/store/zrs8kfdrlxdxaq75w281aqa7ng5ij9h9-motrix-next-3.4.8/bin/motrixnext-aria2c&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- motrix-next

---

Error logs: `aarch64-darwin`

motrix-next
<pre>running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

/nix/build/nix-8016-2085786680/source
Finished cargoCheckHook
checkPhase completed in 2 minutes 40 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-8016-2085786680/ in /nix/store/88g0k69cvxv7wnj7l714rv1ss5ck92yw-motrix-next-3.4.8...
patching script interpreter paths in /nix/store/88g0k69cvxv7wnj7l714rv1ss5ck92yw-motrix-next-3.4.8
stripping (with command strip and flags -S) in  /nix/store/88g0k69cvxv7wnj7l714rv1ss5ck92yw-motrix-next-3.4.8/Applications
ln: failed to create symbolic link &#x27;/nix/store/88g0k69cvxv7wnj7l714rv1ss5ck92yw-motrix-next-3.4.8/bin/motrixnext-aria2c&#x27;: No such file or directory</pre>
