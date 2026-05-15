From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Fri, 15 May 2026 09:34:55 +0000
Message-ID: <519959.c4458666361@nixpkgs.nixlore.dev>
In-Reply-To: <519959@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#issuecomment-4458666361
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#519959](https://github.com/NixOS/nixpkgs/pull/519959)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519959`
Commit: [`a3aa0eb16c80fe93eef529135349c0c99c48c896`](https://github.com/NixOS/nixpkgs/commit/a3aa0eb16c80fe93eef529135349c0c99c48c896) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3aa0eb16c80fe93eef529135349c0c99c48c896..pull/519959/head))
Merge: [`f0039840a7e3c270b41e776add7b7f7fc86dbf7a`](https://github.com/NixOS/nixpkgs/commit/f0039840a7e3c270b41e776add7b7f7fc86dbf7a)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/25906034856

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icm

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- icm

---

Error logs: `x86_64-darwin`

icm
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-10931-3556193226/ in /nix/store/n76bp9yhdncg5xnc6xwh6nwqcavf5g6r-icm-0.10.49...
patching script interpreter paths in /nix/store/n76bp9yhdncg5xnc6xwh6nwqcavf5g6r-icm-0.10.49
stripping (with command strip and flags -S) in  /nix/store/n76bp9yhdncg5xnc6xwh6nwqcavf5g6r-icm-0.10.49/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.10.49 in the output of the command /nix/store/n76bp9yhdncg5xnc6xwh6nwqcavf5g6r-icm-0.10.49/bin/icm --version
dyld[36283]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;D1974AAF-4382-3B13-9801-C04EEE4113B0&gt; {{storeDir}}/bin/icm
  Reason: no LC_RPATH&#x27;s found
Did not find version 0.10.49 in the output of the command /nix/store/n76bp9yhdncg5xnc6xwh6nwqcavf5g6r-icm-0.10.49/bin/icm --help
dyld[36389]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;D1974AAF-4382-3B13-9801-C04EEE4113B0&gt; {{storeDir}}/bin/icm
  Reason: no LC_RPATH&#x27;s found</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- icm

---

Error logs: `aarch64-darwin`

icm
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-20886-2629164891/ in /nix/store/j45a7xpgfvqlmd0gf7xqqn75zkbjx19q-icm-0.10.49...
patching script interpreter paths in /nix/store/j45a7xpgfvqlmd0gf7xqqn75zkbjx19q-icm-0.10.49
stripping (with command strip and flags -S) in  /nix/store/j45a7xpgfvqlmd0gf7xqqn75zkbjx19q-icm-0.10.49/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.10.49 in the output of the command /nix/store/j45a7xpgfvqlmd0gf7xqqn75zkbjx19q-icm-0.10.49/bin/icm --version
dyld[33054]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;613FD023-511F-330C-BA68-13BBD13DE7C5&gt; {{storeDir}}/bin/icm
  Reason: no LC_RPATH&#x27;s found
Did not find version 0.10.49 in the output of the command /nix/store/j45a7xpgfvqlmd0gf7xqqn75zkbjx19q-icm-0.10.49/bin/icm --help
dyld[33060]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;613FD023-511F-330C-BA68-13BBD13DE7C5&gt; {{storeDir}}/bin/icm
  Reason: no LC_RPATH&#x27;s found</pre>
