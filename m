From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.5.9 -> 2.5.10
Date: Sat, 04 Oct 2025 17:50:30 +0000
Message-ID: <448357.c3368443603@nixpkgs.nixlore.dev>
In-Reply-To: <448357@nixpkgs.nixlore.dev>
References: <448357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448357#issuecomment-3368443603
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448357`
Commit: [`8dae1ac8a1a257634167ccb56c4928585e17faf9`](https://github.com/NixOS/nixpkgs/commit/8dae1ac8a1a257634167ccb56c4928585e17faf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dae1ac8a1a257634167ccb56c4928585e17faf9..pull/448357/head))
Merge: [`e970e57975e68969ade2b41dc7eb93c65a9feac2`](https://github.com/NixOS/nixpkgs/commit/e970e57975e68969ade2b41dc7eb93c65a9feac2)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245446765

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
   Release Name: 2.5.10
   Release Date: 2025-10-02
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/49wp8yqxylmbf9iiy7pk1zxqwj2fginz-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/sd4w0lwyxjv3kimr34qq7naz9fspz1hb-teams-for-linux-2.5.10/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/sd4w0lwyxjv3kimr34qq7naz9fspz1hb-teams-for-linux-2.5.10
checking for references to /build/ in /nix/store/sd4w0lwyxjv3kimr34qq7naz9fspz1hb-teams-for-linux-2.5.10...
patching script interpreter paths in /nix/store/sd4w0lwyxjv3kimr34qq7naz9fspz1hb-teams-for-linux-2.5.10
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.5.10 in the output of the command /nix/store/sd4w0lwyxjv3kimr34qq7naz9fspz1hb-teams-for-linux-2.5.10/bin/teams-for-linux --version
[798:1004/144947.927721:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- teams-for-linux

---

Error logs: `aarch64-linux`

teams-for-linux
<pre>🔄 Generating Debian changelog...
✅ Release info ready for Linux publishing
   Release Name: 2.5.10
   Release Date: 2025-10-02
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/5wpdxaa77sh27n557jpxfwqbw3qyc31v-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/lwb18sdzszi9cszz22bc1faf82hy4wcq-teams-for-linux-2.5.10/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/lwb18sdzszi9cszz22bc1faf82hy4wcq-teams-for-linux-2.5.10
checking for references to /build/ in /nix/store/lwb18sdzszi9cszz22bc1faf82hy4wcq-teams-for-linux-2.5.10...
patching script interpreter paths in /nix/store/lwb18sdzszi9cszz22bc1faf82hy4wcq-teams-for-linux-2.5.10
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.5.10 in the output of the command /nix/store/lwb18sdzszi9cszz22bc1faf82hy4wcq-teams-for-linux-2.5.10/bin/teams-for-linux --version
[797:1004/144952.368516:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:169] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[802:1004/144952.391273:ERROR:content/app/content_main_runner_impl.cc:459] Failed to initialize cpuinfo</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- teams-for-linux
