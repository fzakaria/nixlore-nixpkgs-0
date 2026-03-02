From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Mon, 02 Mar 2026 19:10:24 +0000
Message-ID: <495050.c3986317901@nixpkgs.nixlore.dev>
In-Reply-To: <495050@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#issuecomment-3986317901
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495050`
Commit: [`c0103efa3a8d818d277f5a4891177e001707e415`](https://github.com/NixOS/nixpkgs/commit/c0103efa3a8d818d277f5a4891177e001707e415) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0103efa3a8d818d277f5a4891177e001707e415..pull/495050/head))
Merge: [`2219b179a98282db8c0509971a97c9c429f06b9f`](https://github.com/NixOS/nixpkgs/commit/2219b179a98282db8c0509971a97c9c429f06b9f)

Logs: https://github.com/dbreyfogle/nixpkgs-review-gha/actions/runs/22591243320

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-copilot-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-copilot-cli

---

Error logs: `x86_64-darwin`

github-copilot-cli
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
installPhase completed in 31 seconds
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4234-2336554571/ in /nix/store/nkswwgjhg0d4ffr9nc3147hhpja5m9nv-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/nkswwgjhg0d4ffr9nc3147hhpja5m9nv-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/nkswwgjhg0d4ffr9nc3147hhpja5m9nv-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
0002C50A02000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/nkswwgjhg0d4ffr9nc3147hhpja5m9nv-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
0032E40802000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- github-copilot-cli

---

Error logs: `aarch64-darwin`

github-copilot-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-8147-3266208202/ in /nix/store/bijqcwf43ybgvdsx9q85j9bf43206mwk-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/bijqcwf43ybgvdsx9q85j9bf43206mwk-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/bijqcwf43ybgvdsx9q85j9bf43206mwk-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
40E2E2F701000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/bijqcwf43ybgvdsx9q85j9bf43206mwk-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
40E2E2F701000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>
