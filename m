From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport #426485 to `release-25.05`
Date: Sat, 19 Jul 2025 09:36:41 +0000
Message-ID: <426614.c3092214347@nixpkgs.nixlore.dev>
In-Reply-To: <426614@nixpkgs.nixlore.dev>
References: <426614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426614#issuecomment-3092214347
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426614`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/16387309118

---
### `x86_64-linux`

  :x: 1 package failed to build:

- glab

---

Error logs: `x86_64-linux`

glab
<pre>checkPhase completed in 1 minutes 10 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
fatal: Needed a single revision
fatal: Needed a single revision
go run ./cmd/gen-docs/docs.go --manpage --path ./share/man/man1
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0
shrinking /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0/bin/.glab-wrapped
shrinking /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0/bin/glab
checking for references to /build/ in /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0...
gzipping man pages under /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0/share/man/
patching script interpreter paths in /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0
stripping (with command strip and flags -S -p) in  /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.62.0 in the output of the command /nix/store/4j58zj4k042bcrb05wj4dx56z7mx8p4p-glab-1.62.0/bin/glab version
failed to read configuration:  mkdir glab-cli: permission denied</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glab

---

Error logs: `aarch64-linux`

glab
<pre>checkPhase completed in 34 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
fatal: Needed a single revision
fatal: Needed a single revision
go run ./cmd/gen-docs/docs.go --manpage --path ./share/man/man1
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0
shrinking /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0/bin/.glab-wrapped
shrinking /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0/bin/glab
checking for references to /build/ in /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0...
gzipping man pages under /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0/share/man/
patching script interpreter paths in /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0
stripping (with command strip and flags -S -p) in  /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.62.0 in the output of the command /nix/store/kls061qh8qp0mcy256i5v6azix4rqvzb-glab-1.62.0/bin/glab version
failed to read configuration:  mkdir glab-cli: permission denied</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glab

---

Error logs: `x86_64-darwin`

glab
<pre>Initialized empty Git repository in /nix/build/nix-build-glab-1.62.0.drv-0/source/.git/
ok  	gitlab.com/gitlab-org/cli/cmd/glab	2.459s
checkPhase completed in 1 minutes 32 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
fatal: Needed a single revision
fatal: Needed a single revision
go run ./cmd/gen-docs/docs.go --manpage --path ./share/man/man1
installPhase completed in 35 seconds
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-glab-1.62.0.drv-0/ in /nix/store/fwakv5zlrk7iydnxpic94zb0j7majk51-glab-1.62.0...
gzipping man pages under /nix/store/fwakv5zlrk7iydnxpic94zb0j7majk51-glab-1.62.0/share/man/
patching script interpreter paths in /nix/store/fwakv5zlrk7iydnxpic94zb0j7majk51-glab-1.62.0
stripping (with command strip and flags -S) in  /nix/store/fwakv5zlrk7iydnxpic94zb0j7majk51-glab-1.62.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.62.0 in the output of the command /nix/store/fwakv5zlrk7iydnxpic94zb0j7majk51-glab-1.62.0/bin/glab version
failed to read configuration:  mkdir glab-cli: operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glab

---

Error logs: `aarch64-darwin`

glab
<pre>hint: 	git branch -m <name>
Initialized empty Git repository in /nix/build/nix-build-glab-1.62.0.drv-0/source/.git/
ok  	gitlab.com/gitlab-org/cli/cmd/glab	0.145s
checkPhase completed in 34 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
fatal: Needed a single revision
fatal: Needed a single revision
go run ./cmd/gen-docs/docs.go --manpage --path ./share/man/man1
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/build/nix-build-glab-1.62.0.drv-0/ in /nix/store/4qdbwff8c76m56wz72qwjyvv4dsf4h0b-glab-1.62.0...
gzipping man pages under /nix/store/4qdbwff8c76m56wz72qwjyvv4dsf4h0b-glab-1.62.0/share/man/
patching script interpreter paths in /nix/store/4qdbwff8c76m56wz72qwjyvv4dsf4h0b-glab-1.62.0
stripping (with command strip and flags -S) in  /nix/store/4qdbwff8c76m56wz72qwjyvv4dsf4h0b-glab-1.62.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 1.62.0 in the output of the command /nix/store/4qdbwff8c76m56wz72qwjyvv4dsf4h0b-glab-1.62.0/bin/glab version
failed to read configuration:  mkdir glab-cli: operation not permitted</pre>
