From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.klayout: 0.30.4.post1 -> 0.30.5
Date: Thu, 22 Jan 2026 11:52:15 +0000
Message-ID: <482632.c3783988901@nixpkgs.nixlore.dev>
In-Reply-To: <482632@nixpkgs.nixlore.dev>
References: <482632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482632#issuecomment-3783988901
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482632`
Commit: `a1b38825bd151d278f73f15e80777b260847009d`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- lctime
- lctime.dist
- librelane
- librelane.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `x86_64-linux`

python313Packages.klayout
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
writing src/pymod/distutils_src/klayout.egg-info/PKG-INFO
writing dependency_links to src/pymod/distutils_src/klayout.egg-info/dependency_links.txt
writing top-level names to src/pymod/distutils_src/klayout.egg-info/top_level.txt
reading manifest file &#x27;src/pymod/distutils_src/klayout.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;*.cc&#x27; under directory &#x27;src/version&#x27;
warning: no files found matching &#x27;*.cc&#x27; under directory &#x27;src/plugins/*/db_plugin&#x27;
warning: no files found matching &#x27;*.h&#x27; under directory &#x27;src/plugins/*/db_plugin&#x27;
warning: no files found matching &#x27;src/py.typed&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;src/pymod/distutils_src/klayout.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	tomli</pre>

Missing dependencies : tomli for the build
