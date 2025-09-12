From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.color-matcher: init at 0.6.0
Date: Fri, 12 Sep 2025 16:08:32 +0000
Message-ID: <436461.c3285875707@nixpkgs.nixlore.dev>
In-Reply-To: <436461@nixpkgs.nixlore.dev>
References: <436461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436461#issuecomment-3285875707
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436461`
Commit: [`65845b3ca9cb332a81e2446c04cfb81d920e763e`](https://github.com/NixOS/nixpkgs/commit/65845b3ca9cb332a81e2446c04cfb81d920e763e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65845b3ca9cb332a81e2446c04cfb81d920e763e..pull/436461/head))
Merge: [`6e503ab5667e0ef19b72e77b347e75456afd24fa`](https://github.com/NixOS/nixpkgs/commit/6e503ab5667e0ef19b72e77b347e75456afd24fa)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17679568779

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.color-matcher
- python312Packages.color-matcher.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.color-matcher
- python312Packages.color-matcher.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.color-matcher
- python312Packages.color-matcher.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist

---

Error logs: `x86_64-darwin`

python312Packages.color-matcher
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/y9v13qsnc1hr8fxcwmv93q099xvlv2vv-color-matcher-0.6.0.tar.gz
source root is color-matcher-0.6.0
setting SOURCE_DATE_EPOCH to timestamp 1743368205 of file &quot;color-matcher-0.6.0/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
&lt;string&gt;:92: (WARNING/2) Cannot analyze code. Pygments package not found.
&lt;string&gt;:238: (WARNING/2) Cannot analyze code. Pygments package not found.

ERROR Missing dependencies:
	py2app</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.color-matcher
- python312Packages.color-matcher.dist
- python313Packages.color-matcher
- python313Packages.color-matcher.dist

---

Error logs: `aarch64-darwin`

python312Packages.color-matcher
<pre>source root is color-matcher-0.6.0
setting SOURCE_DATE_EPOCH to timestamp 1743368205 of file &quot;color-matcher-0.6.0/setup.cfg&quot;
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
* Getting build dependencies for wheel...
&lt;string&gt;:92: (WARNING/2) Cannot analyze code. Pygments package not found.
&lt;string&gt;:238: (WARNING/2) Cannot analyze code. Pygments package not found.

ERROR Missing dependencies:
	py2app</pre>
