From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.27.4 -> 2.27.5
Date: Fri, 27 Nov 2026 18:06:09 +0000
Message-ID: <591379.c7225125876@nixpkgs.nixlore.dev>
In-Reply-To: <591379@nixpkgs.nixlore.dev>
References: <591379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591379#issuecomment-7225125876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591379`
Commit: `8247451a9607025bd38791b672000dcb2b70eed3`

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
<pre>/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/csv/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/csv/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/actions/tools/configure-baseline.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/actions/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/yaml/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/yaml/tools/qltest.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/yaml/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/csharp/tools/pre-finalize.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/csharp/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/javascript/tools/configure-baseline.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/javascript/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/javascript/tools/index-dir.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/ruby/tools/autobuild.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/ruby/tools/qltest.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
/nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/codeql/ruby/tools/index-files.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/sh&quot;
making symlink relative: /nix/store/nckh0wkq0ilawbm8xnzs1wymzax9z3sd-codeql-2.27.5/bin/codeql
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
find: unknown predicate `-xattr&#x27;
xargs: failed to run command &#x27;xattr&#x27;: No such file or directory</pre>
