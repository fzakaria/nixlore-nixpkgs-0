From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bincopy: enable tests
Date: Thu, 30 Jul 2026 23:02:17 +0000
Message-ID: <543371.c5137150016@nixpkgs.nixlore.dev>
In-Reply-To: <543371@nixpkgs.nixlore.dev>
References: <543371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543371#issuecomment-5137150016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543371`
Commit: `ed1ce88df90daf40b21ad3b5fda28c16536635ff`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.spsdk
- python314Packages.spsdk

  :white_check_mark: 2 packages built:

- python313Packages.bincopy
- python314Packages.bincopy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.spsdk
- python314Packages.spsdk

  :white_check_mark: 2 packages built:

- python313Packages.bincopy
- python314Packages.bincopy

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.spsdk
- python314Packages.spsdk

  :white_check_mark: 2 packages built:

- python313Packages.bincopy
- python314Packages.bincopy

---

python313Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/mvpwfm6glqdim081v4lb6r3hxb4iplpa-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 22:51:53] ERROR    listing git files failed - pretending    8;id=6612025;file:///nix/store/mvpwfm6glqdim081v4lb6r3hxb4iplpa-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/_file_finders/_git.py_git.py8;;:8;id=6612026;file:///nix/store/mvpwfm6glqdim081v4lb6r3hxb4iplpa-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/_file_finders/_git.py#37378;;
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/bin/python3.13):
	setuptools_scm&lt;10
		wanted: &lt;10
		found: 10.0.5</pre>

python314Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/8n213wh6jrg1sha7fzkq98djddag53nc-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 22:51:54] ERROR    listing git files failed - pretending    8;id=3173398;file:///nix/store/8n213wh6jrg1sha7fzkq98djddag53nc-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/_file_finders/_git.py_git.py8;;:8;id=3173399;file:///nix/store/8n213wh6jrg1sha7fzkq98djddag53nc-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/_file_finders/_git.py#37378;;
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14):
	setuptools_scm&lt;10
		wanted: &lt;10
		found: 10.0.5</pre>

---

python313Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/566mxvs5nmby9g8c4nsldxgf2hs94ghb-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 23:01:29] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/bin/python3.13):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>

python314Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/q9dmmf1vcfpcx3dylgqxr681kpqvncxy-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 23:01:47] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>

---

python313Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/0gawridwzxrdxrihfbx90a7yi44pz69b-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 22:52:06] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/bin/python3.13):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>

python314Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/vy6jggxw0f3c9kc1b1v6z9sypv677vb7-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[07/30/26 22:52:09] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>
