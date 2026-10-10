From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidgzip: fix newer setuptools compiler API
Date: Sat, 10 Oct 2026 04:42:11 +0000
Message-ID: <572344.c6093869526@nixpkgs.nixlore.dev>
In-Reply-To: <572344@nixpkgs.nixlore.dev>
References: <572344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572344#issuecomment-6093869526
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572344`
Commit: `170b51900fc767b77d5ad92ee04c1d2e98634461`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python314Packages.ratarmountcore
- ratarmount
- python314Packages.ratarmount
- python313Packages.ratarmountcore
- python313Packages.ratarmount

  ✅ 3 packages built:

- python313Packages.rapidgzip
- python314Packages.rapidgzip
- rapidgzip

---

python314Packages.ratarmountcore
<pre>
!!
  self._finalize_license_expression()
running egg_info
creating ratarmountcore.egg-info
writing ratarmountcore.egg-info/PKG-INFO
writing dependency_links to ratarmountcore.egg-info/dependency_links.txt
writing entry points to ratarmountcore.egg-info/entry_points.txt
writing requirements to ratarmountcore.egg-info/requires.txt
writing top-level names to ratarmountcore.egg-info/top_level.txt
writing manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
adding license file &#x27;ratarmountcore/_external/pyfatfs/LICENSE&#x27;
writing manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14):
	setuptools&lt;=82,&gt;=61
		wanted: &lt;=82,&gt;=61
		found: 83.0.0</pre>

python313Packages.ratarmountcore
<pre>
!!
  self._finalize_license_expression()
running egg_info
creating ratarmountcore.egg-info
writing ratarmountcore.egg-info/PKG-INFO
writing dependency_links to ratarmountcore.egg-info/dependency_links.txt
writing entry points to ratarmountcore.egg-info/entry_points.txt
writing requirements to ratarmountcore.egg-info/requires.txt
writing top-level names to ratarmountcore.egg-info/top_level.txt
writing manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;
adding license file &#x27;LICENSE&#x27;
adding license file &#x27;ratarmountcore/_external/pyfatfs/LICENSE&#x27;
writing manifest file &#x27;ratarmountcore.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/bin/python3.13):
	setuptools&lt;=82,&gt;=61
		wanted: &lt;=82,&gt;=61
		found: 83.0.0</pre>
