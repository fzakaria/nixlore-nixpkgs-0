From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waves: init at 0.1.41
Date: Thu, 12 Feb 2026 07:01:52 +0000
Message-ID: <489484.c3889030293@nixpkgs.nixlore.dev>
In-Reply-To: <489484@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484#issuecomment-3889030293
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489484`
Commit: [`d50bf787f4fb56fe7ce7107b0c6074f7719e98cf`](https://github.com/NixOS/nixpkgs/commit/d50bf787f4fb56fe7ce7107b0c6074f7719e98cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d50bf787f4fb56fe7ce7107b0c6074f7719e98cf..pull/489484/head))
Merge: [`67c70d8170e6b7f856f565fa7069a4d3a3b70ac1`](https://github.com/NixOS/nixpkgs/commit/67c70d8170e6b7f856f565fa7069a4d3a3b70ac1)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/21936532338

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489484-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/szj2sz2n7daqc2qdqfzvv3jrccq1lrd8-waves-0.1.39
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- waves

---
### `aarch64-linux`

  :x: 1 package failed to build:

- waves

---

Error logs: `aarch64-linux`

waves
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wc0ahrzj0cl7q531ii7bfawlk80k6i3a-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# github.com/llehouerou/waves/internal/stderr
internal/stderr/stderr_unix.go:44:16: undefined: syscall.Dup2
internal/stderr/stderr_unix.go:87:14: undefined: syscall.Dup2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- waves

---

Error logs: `x86_64-darwin`

waves
<pre>Building subPackage ./internal/ui/popup
Building subPackage ./internal/ui/queuepanel
Building subPackage ./internal/ui/render
Building subPackage ./internal/ui/scanreport
Building subPackage ./internal/ui/similarartists
Building subPackage ./internal/ui/statepopup
Building subPackage ./internal/ui/styles
Building subPackage ./internal/ui/testutil
Building subPackage ./internal/ui/textinput
buildPhase completed in 5 minutes 20 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/llehouerou/waves/internal/albumpreset	0.492s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-60975-3001500030/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/llehouerou/waves/internal/app	1.277s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- waves

---

Error logs: `aarch64-darwin`

waves
<pre>Building subPackage ./internal/ui/popup
Building subPackage ./internal/ui/queuepanel
Building subPackage ./internal/ui/render
Building subPackage ./internal/ui/scanreport
Building subPackage ./internal/ui/similarartists
Building subPackage ./internal/ui/statepopup
Building subPackage ./internal/ui/styles
Building subPackage ./internal/ui/testutil
Building subPackage ./internal/ui/textinput
buildPhase completed in 2 minutes 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/llehouerou/waves/internal/albumpreset	0.031s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-4304-570476550/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/llehouerou/waves/internal/app	0.068s
FAIL</pre>
