From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.19.0 -> 0.20.0
Date: Mon, 06 Oct 2025 02:21:15 +0000
Message-ID: <448984.c3369712404@nixpkgs.nixlore.dev>
In-Reply-To: <448984@nixpkgs.nixlore.dev>
References: <448984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448984#issuecomment-3369712404
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448984`
Commit: [`acbc1fe81071fcffe97fa4e595cfe84f3777495b`](https://github.com/NixOS/nixpkgs/commit/acbc1fe81071fcffe97fa4e595cfe84f3777495b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acbc1fe81071fcffe97fa4e595cfe84f3777495b..pull/448984/head))
Merge: [`d58e71d31efaddbccadd2ba4e9078b7b55ab42f9`](https://github.com/NixOS/nixpkgs/commit/d58e71d31efaddbccadd2ba4e9078b7b55ab42f9)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18268013273

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boundary

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boundary

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- boundary

---

Error logs: `x86_64-darwin`

boundary
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5dv0w90jjjg3grn8h5ca6kaarf22xi2n-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-8945-2575868577/ in /nix/store/31wrm7z1394nhvy8axmi2l49q0nd8g45-boundary-0.20.0...
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- boundary

---

Error logs: `aarch64-darwin`

boundary
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4sby9dim85i5f2ibcjjfn3j87699kdiw-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-27359-4208592935/ in /nix/store/cydrgam3y90xa2apv8k1rb0klqn434ax-boundary-0.20.0...
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.41.0/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
