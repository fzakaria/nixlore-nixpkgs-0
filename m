From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: fix static build
Date: Thu, 30 Jul 2026 21:38:26 +0000
Message-ID: <526970.c5136530642@nixpkgs.nixlore.dev>
In-Reply-To: <526970@nixpkgs.nixlore.dev>
References: <526970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526970#issuecomment-5136530642
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526970`
Commit: `8b41c4f055703fc69ae6582e68ebfa53d5bc05a9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- das
- wordlists

  :white_check_mark: 18 packages built:

- asn
- crowbar
- embedxpl
- gnome-nettool
- luminaut
- nagiosPlugins.check_ssl_cert
- netpeek
- nmap
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rmount
- rustscan
- tests.home-assistant-components.nmap_tracker
- unimap
- zenmap

---

das
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built divideandscan-1.0.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/divideandscan-1.0.3...OK
Repacking wheel as ./divideandscan-1.0.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for divideandscan-1.0.3-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.0.0 not satisfied by version 3.0.4</pre>
