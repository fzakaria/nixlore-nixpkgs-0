From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 2.15.0 -> 2.17.0
Date: Mon, 02 Mar 2026 07:10:22 +0000
Message-ID: <494079.c3982555584@nixpkgs.nixlore.dev>
In-Reply-To: <494079@nixpkgs.nixlore.dev>
References: <494079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494079#issuecomment-3982555584
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494079`
Commit: `0131949562471896d24f90f8b6f54a4dec46e477`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ntfy-sh

---

Error logs: `aarch64-darwin`

ntfy-sh
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: git: No such file or directory
make: git: No such file or directory
python3 -m venv ./venv
(. venv/bin/activate &amp;&amp; python3 -m mkdocs build)
INFO    -  Cleaning site directory
INFO    -  Building documentation to directory: /nix/var/nix/b/2w9h9gj9y8racxy7dsgqyjiv2d/source/server/docs
INFO    -  Documentation built in 2.61 seconds
Building subPackage .
# heckel.io/ntfy/v2/cmd
cmd/serve.go:509:26: undefined: maybeRunAsService
cmd/serve.go:517:5: undefined: sigHandlerConfigReload</pre>
