From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Tue, 03 Mar 2026 15:23:51 +0000
Message-ID: <496233.c3991782834@nixpkgs.nixlore.dev>
In-Reply-To: <496233@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#issuecomment-3991782834
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496233`
Commit: [`b90bc00cc5af2ab38ccdf7ef358456a02140d8a0`](https://github.com/NixOS/nixpkgs/commit/b90bc00cc5af2ab38ccdf7ef358456a02140d8a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b90bc00cc5af2ab38ccdf7ef358456a02140d8a0..pull/496233/head))
Merge: [`7eae0c5bcde1b39e37d323df6b3a779067234c9e`](https://github.com/NixOS/nixpkgs/commit/7eae0c5bcde1b39e37d323df6b3a779067234c9e)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/22629519984

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- searchix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- searchix

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- searchix

---

Error logs: `x86_64-darwin`

searchix
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/searchix-web
buildPhase completed in 1 minutes 9 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	alin.ovh/searchix/cmd/searchix-web	[no test files]
checkPhase completed in 1 minutes 4 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- searchix

---

Error logs: `aarch64-darwin`

searchix
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/searchix-web
buildPhase completed in 50 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	alin.ovh/searchix/cmd/searchix-web	[no test files]
checkPhase completed in 49 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.65.10/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
