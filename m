From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alure2, python312Packages.palace: fix build with cmake4
Date: Mon, 03 Nov 2025 18:50:57 +0000
Message-ID: <458189.c3482018339@nixpkgs.nixlore.dev>
In-Reply-To: <458189@nixpkgs.nixlore.dev>
References: <458189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458189#issuecomment-3482018339
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458189`
Commit: [`3481c6a3b41e9a7d66c56d78e9ff936364547226`](https://github.com/NixOS/nixpkgs/commit/3481c6a3b41e9a7d66c56d78e9ff936364547226) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3481c6a3b41e9a7d66c56d78e9ff936364547226..pull/458189/head))
Merge: [`fafa9670f9e8605aa73deafe982ae9b9153fd755`](https://github.com/NixOS/nixpkgs/commit/fafa9670f9e8605aa73deafe982ae9b9153fd755)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19045568143

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.palace
- python312Packages.palace.dist

  :white_check_mark: 1 package built:

- alure2

---

Error logs: `x86_64-linux`

python312Packages.palace
<pre>running egg_info
creating palace.egg-info
writing palace.egg-info/PKG-INFO
writing dependency_links to palace.egg-info/dependency_links.txt
writing requirements to palace.egg-info/requires.txt
writing top-level names to palace.egg-info/top_level.txt
writing manifest file &#x27;palace.egg-info/SOURCES.txt&#x27;
creating build/temp.linux-x86_64-cpython-312
copying /build/source/CMakeLists.txt -&gt; build/temp.linux-x86_64-cpython-312
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
error: Command &#x27;[&#x27;cmake&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.palace
- python312Packages.palace.dist

  :white_check_mark: 1 package built:

- alure2

---

Error logs: `aarch64-linux`

python312Packages.palace
<pre>running egg_info
creating palace.egg-info
writing palace.egg-info/PKG-INFO
writing dependency_links to palace.egg-info/dependency_links.txt
writing requirements to palace.egg-info/requires.txt
writing top-level names to palace.egg-info/top_level.txt
writing manifest file &#x27;palace.egg-info/SOURCES.txt&#x27;
creating build/temp.linux-aarch64-cpython-312
copying /build/source/CMakeLists.txt -&gt; build/temp.linux-aarch64-cpython-312
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
error: Command &#x27;[&#x27;cmake&#x27;, &#x27;.&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
