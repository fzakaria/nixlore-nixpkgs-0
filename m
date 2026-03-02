From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.publicsuffixlist: 1.0.2.20260226 -> 1.0.2.20260228
Date: Mon, 02 Mar 2026 23:09:35 +0000
Message-ID: <496001.c3987530103@nixpkgs.nixlore.dev>
In-Reply-To: <496001@nixpkgs.nixlore.dev>
References: <496001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496001#issuecomment-3987530103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496001`
Commit: `5c02d8325281f964f872d31aae8d5cd9fbec40b3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- parsedmarc
- parsedmarc.dist

  :white_check_mark: 13 packages built:

- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- python314Packages.checkdmarc
- python314Packages.checkdmarc.dist
- python314Packages.publicsuffixlist
- python314Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist

---

Error logs: `x86_64-linux`

parsedmarc
<pre>Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/b7dl8ibsdvnjblnvaywd1jl6yaaq3ziw-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Failed to validate `build-system` in pyproject.toml: Unknown properties: requires_python</pre>
