From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: 0.21.3 -> 0.22.0
Date: Fri, 13 Feb 2026 10:07:56 +0000
Message-ID: <490048.c3896249618@nixpkgs.nixlore.dev>
In-Reply-To: <490048@nixpkgs.nixlore.dev>
References: <490048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490048#issuecomment-3896249618
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490048`
Commit: [`9498ed315662ad3308c2f5395f11da42df3f4ab7`](https://github.com/NixOS/nixpkgs/commit/9498ed315662ad3308c2f5395f11da42df3f4ab7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9498ed315662ad3308c2f5395f11da42df3f4ab7..pull/490048/head))
Merge: [`0d63cb91eef774160b3095acdbedcd9cfab0a98c`](https://github.com/NixOS/nixpkgs/commit/0d63cb91eef774160b3095acdbedcd9cfab0a98c)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/21982641384

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resterm

---

Error logs: `x86_64-darwin`

resterm
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/g7bq779i0cn6wk34mdx7ghf5y4avxfnf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/resterm
buildPhase completed in 1 minutes 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-56894-315491501/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/unkn0wn-root/resterm/cmd/resterm	1.561s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resterm

---

Error logs: `aarch64-darwin`

resterm
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/resterm
buildPhase completed in 42 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-7942-2060957957/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/unkn0wn-root/resterm/cmd/resterm	0.031s
FAIL</pre>
