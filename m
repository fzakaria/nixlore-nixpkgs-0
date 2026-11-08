From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.27.2 -> 2.27.4
Date: Sun, 08 Nov 2026 16:34:35 +0000
Message-ID: <580775.c6724088151@nixpkgs.nixlore.dev>
In-Reply-To: <580775@nixpkgs.nixlore.dev>
References: <580775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580775#issuecomment-6724088151
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580775`
Commit: `8bdba2ae2e667a2386f66d3126cdaa7664f9368e`

---
### `x86_64-linux`

  ✅ 1 package built:

- codeql

---
### `aarch64-linux`

  ✅ 1 package built:

- codeql

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- codeql

---

codeql
<pre>/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/csv/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/csv/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/actions/tools/configure-baseline.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/actions/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/yaml/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/yaml/tools/qltest.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/yaml/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/csharp/tools/pre-finalize.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/csharp/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/javascript/tools/configure-baseline.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/javascript/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/javascript/tools/index-dir.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/ruby/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/ruby/tools/qltest.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
/nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/codeql/ruby/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/0xvlm2gh32710pjdswinpjqyahpfifiq-bash-5.3p20/bin/sh&quot;
making symlink relative: /nix/store/ywm2x6fhkx4c35qii2qx2mwzl308q0nc-codeql-2.27.4/bin/codeql
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
find: unknown predicate `-xattr&#x27;
xargs: failed to run command &#x27;xattr&#x27;: No such file or directory</pre>
