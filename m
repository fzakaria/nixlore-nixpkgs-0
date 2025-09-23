From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Tue, 23 Sep 2025 14:04:37 +0000
Message-ID: <428636.c3324167892@nixpkgs.nixlore.dev>
In-Reply-To: <428636@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#issuecomment-3324167892
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428636`
Commit: `2f951c695cc45b0e9d72ea15df497340787f6898`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- egctl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- egctl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- egctl

---

Error logs: `x86_64-linux`

egctl
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/2ncnfkz0jyybzak4wlc385mmkwjgscja-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/egctl
vendor/github.com/replicatedhq/troubleshoot/pkg/collect/mssql.go:12:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor</pre>

---

Error logs: `aarch64-linux`

egctl
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/2ncnfkz0jyybzak4wlc385mmkwjgscja-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/egctl
vendor/github.com/replicatedhq/troubleshoot/pkg/collect/mssql.go:12:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor</pre>
