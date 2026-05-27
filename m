From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipekit: init at 6.65.5
Date: Wed, 27 May 2026 14:55:13 +0000
Message-ID: <522171.c4555710528@nixpkgs.nixlore.dev>
In-Reply-To: <522171@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171#issuecomment-4555710528
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522171`
Commit: [`1e6316498e66a4bd4e35f05b730db1e9e1b8d0fd`](https://github.com/NixOS/nixpkgs/commit/1e6316498e66a4bd4e35f05b730db1e9e1b8d0fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e6316498e66a4bd4e35f05b730db1e9e1b8d0fd..pull/522171/head))
Merge: [`71b8f4066ea5267110433b4693d884e4fc1f4124`](https://github.com/NixOS/nixpkgs/commit/71b8f4066ea5267110433b4693d884e4fc1f4124)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26518854731

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pipekit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pipekit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pipekit

---

pipekit
<pre>unpacking source archive /nix/store/f1lwq8ws8abypsyy4jpd7lf0viwxv7jh-cli_6.65.5_darwin_amd64.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1779262157 of file &quot;./pipekit&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4148-2908507237/ in /nix/store/njyb3air26pg0a9jc4q02p3fccfhyjxn-pipekit-6.65.5...
patching script interpreter paths in /nix/store/njyb3air26pg0a9jc4q02p3fccfhyjxn-pipekit-6.65.5
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 6.65.5 in the output of the command /nix/store/njyb3air26pg0a9jc4q02p3fccfhyjxn-pipekit-6.65.5/bin/pipekit version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/go/pkg/mod/modernc.org/libc@v1.65.8/honnef.co/go/netdb/netdb.go:700 +0x725</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pipekit

---

pipekit
<pre>setting SOURCE_DATE_EPOCH to timestamp 1779262158 of file &quot;./pipekit&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-15109-1081693997/ in /nix/store/52xjqjk5ij1f9rps4ihzl3z4jn4kxxvd-pipekit-6.65.5...
patching script interpreter paths in /nix/store/52xjqjk5ij1f9rps4ihzl3z4jn4kxxvd-pipekit-6.65.5
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 6.65.5 in the output of the command /nix/store/52xjqjk5ij1f9rps4ihzl3z4jn4kxxvd-pipekit-6.65.5/bin/pipekit version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/go/pkg/mod/modernc.org/libc@v1.65.8/honnef.co/go/netdb/netdb.go:700 +0x5ac</pre>
