From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 0.0.415 -> 0.0.420; disable auto update
Date: Sat, 28 Feb 2026 03:27:43 +0000
Message-ID: <495050.c3976242146@nixpkgs.nixlore.dev>
In-Reply-To: <495050@nixpkgs.nixlore.dev>
References: <495050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495050#issuecomment-3976242146
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495050`
Commit: [`545ebb248f360da4c7afbfee2afaab0ee95368cb`](https://github.com/NixOS/nixpkgs/commit/545ebb248f360da4c7afbfee2afaab0ee95368cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/545ebb248f360da4c7afbfee2afaab0ee95368cb..pull/495050/head))
Merge: [`e2c30bba72174af479d75c934e97a7cd3305ed05`](https://github.com/NixOS/nixpkgs/commit/e2c30bba72174af479d75c934e97a7cd3305ed05)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22512294345

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495050-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zvkkzxawhkw0xai38ccvagdr9c5izkhz-github-copilot-cli-0.0.420
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495050-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yw8yx207blr62dwkl8r77ix57zql6fcf-github-copilot-cli-0.0.420
```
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
checking for references to /nix/build/nix-3080-3457031299/ in /nix/store/5a728w7kvqajrqx7348na3z4s2x5695b-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/5a728w7kvqajrqx7348na3z4s2x5695b-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/5a728w7kvqajrqx7348na3z4s2x5695b-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
0022CE0A02000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/5a728w7kvqajrqx7348na3z4s2x5695b-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
00D22F0B02000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>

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
checking for references to /nix/build/nix-28051-2552203755/ in /nix/store/mjjx5sm52w261pzyr5rdw7536r4hmj71-github-copilot-cli-0.0.420...
patching script interpreter paths in /nix/store/mjjx5sm52w261pzyr5rdw7536r4hmj71-github-copilot-cli-0.0.420
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.420 in the output of the command /nix/store/mjjx5sm52w261pzyr5rdw7536r4hmj71-github-copilot-cli-0.0.420/bin/copilot --version
copilot: OpenSSL configuration error:
40E20F0702000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)
Did not find version 0.0.420 in the output of the command /nix/store/mjjx5sm52w261pzyr5rdw7536r4hmj71-github-copilot-cli-0.0.420/bin/copilot --help
copilot: OpenSSL configuration error:
40E20F0702000000:error:80000001:system library:BIO_new_file:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:67:calling fopen(/System/Library/OpenSSL//openssl.cnf, rb)</pre>
