From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.27.2 -> 2.27.4
Date: Sun, 08 Nov 2026 02:12:52 +0000
Message-ID: <580775.c6716035618@nixpkgs.nixlore.dev>
In-Reply-To: <580775@nixpkgs.nixlore.dev>
References: <580775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580775#issuecomment-6716035618
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580775`
Commit: `c84963e2d274e9dab40cb725595f7d102cda3938`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- codeql

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- codeql

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- codeql

---

codeql
<pre>https://cache.nixos.org/k4d3vi78cmaf3gw0bc2shnydjpc44m5i.narinfo
https://nix-community.cachix.org/k4d3vi78cmaf3gw0bc2shnydjpc44m5i.narinfo
https://temp-cache.nix-community.org/k4d3vi78cmaf3gw0bc2shnydjpc44m5i.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/qxrym9g002pf042yaibns6b8gfpbz483-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
ln: failed to create symbolic link &#x27;/nix/store/k4d3vi78cmaf3gw0bc2shnydjpc44m5i-codeql-2.27.4/codeql/tools/linux64/libtrace.so&#x27;: No such file or directory</pre>
