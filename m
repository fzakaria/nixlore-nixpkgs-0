From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Mon, 02 Mar 2026 20:07:18 +0000
Message-ID: <495050.c3986640489@nixpkgs.nixlore.dev>
In-Reply-To: <495050@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#issuecomment-3986640489
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495050`
Commit: [`cb8e34362c4c39e3066533f50080e98fd9561bb2`](https://github.com/NixOS/nixpkgs/commit/cb8e34362c4c39e3066533f50080e98fd9561bb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb8e34362c4c39e3066533f50080e98fd9561bb2..pull/495050/head))
Merge: [`502f666ef1e1f2a1189a32701c2afe501f58a011`](https://github.com/NixOS/nixpkgs/commit/502f666ef1e1f2a1189a32701c2afe501f58a011)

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
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5368-193552006/ in /nix/store/hq9ga5l0ikrk1x0xvc74mlk4bqzx1k8f-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/hq9ga5l0ikrk1x0xvc74mlk4bqzx1k8f-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/hq9ga5l0ikrk1x0xvc74mlk4bqzx1k8f-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
00F2490D02000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/hq9ga5l0ikrk1x0xvc74mlk4bqzx1k8f-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
00D2AA0A02000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>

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
checking for references to /nix/build/nix-12069-1660975130/ in /nix/store/6jr57d00dzmmbca5pxjkm23f3j7v4yhi-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/6jr57d00dzmmbca5pxjkm23f3j7v4yhi-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/6jr57d00dzmmbca5pxjkm23f3j7v4yhi-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
40623BF901000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/6jr57d00dzmmbca5pxjkm23f3j7v4yhi-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
40623BF901000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>
