From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.5.10 -> 2.6.6
Date: Tue, 21 Oct 2025 21:50:17 +0000
Message-ID: <454349.c3429691726@nixpkgs.nixlore.dev>
In-Reply-To: <454349@nixpkgs.nixlore.dev>
References: <454349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454349#issuecomment-3429691726
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454349`
Commit: [`e06d166cf848fb8a67045850c9b566a3b518e08f`](https://github.com/NixOS/nixpkgs/commit/e06d166cf848fb8a67045850c9b566a3b518e08f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e06d166cf848fb8a67045850c9b566a3b518e08f..pull/454349/head))
Merge: [`047e7b79b1fd51691110dd73f0b0b51c9f12a558`](https://github.com/NixOS/nixpkgs/commit/047e7b79b1fd51691110dd73f0b0b51c9f12a558)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18698478850

---
### `x86_64-linux`

  :x: 1 package failed to build:

- teams-for-linux

---

Error logs: `x86_64-linux`

teams-for-linux
<pre>🔄 Generating release info for Linux publishing...
🔄 Generating Debian changelog...
✅ Release info ready for Linux publishing
   Release Name: 2.6.1
   Release Date: 2025-01-20
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/vsr7kw571h3m7hqmnc7zwhsc97lxz6wy-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/m96dpmcd1lqq0460bfzfzlminph4hkyz-teams-for-linux-2.6.1/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/m96dpmcd1lqq0460bfzfzlminph4hkyz-teams-for-linux-2.6.1
checking for references to /build/ in /nix/store/m96dpmcd1lqq0460bfzfzlminph4hkyz-teams-for-linux-2.6.1...
patching script interpreter paths in /nix/store/m96dpmcd1lqq0460bfzfzlminph4hkyz-teams-for-linux-2.6.1
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.6.1 in the output of the command /nix/store/m96dpmcd1lqq0460bfzfzlminph4hkyz-teams-for-linux-2.6.1/bin/teams-for-linux --version
[915:1021/214539.377478:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- teams-for-linux

---

Error logs: `aarch64-linux`

teams-for-linux
<pre>🔄 Generating Debian changelog...
✅ Release info ready for Linux publishing
   Release Name: 2.6.1
   Release Date: 2025-01-20
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/m4mw732vf89w8sn850208mh0460fy5j2-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/qc00s5p7v7afm7xkc8gfpg66gk9g2jjf-teams-for-linux-2.6.1/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/qc00s5p7v7afm7xkc8gfpg66gk9g2jjf-teams-for-linux-2.6.1
checking for references to /build/ in /nix/store/qc00s5p7v7afm7xkc8gfpg66gk9g2jjf-teams-for-linux-2.6.1...
patching script interpreter paths in /nix/store/qc00s5p7v7afm7xkc8gfpg66gk9g2jjf-teams-for-linux-2.6.1
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.6.1 in the output of the command /nix/store/qc00s5p7v7afm7xkc8gfpg66gk9g2jjf-teams-for-linux-2.6.1/bin/teams-for-linux --version
[915:1021/214422.261294:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[920:1021/214422.284617:ERROR:content/app/content_main_runner_impl.cc:431] Failed to initialize cpuinfo</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- teams-for-linux
