From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chow-kick: remove unneeded dependencies
Date: Mon, 20 Oct 2025 00:42:20 +0000
Message-ID: <448761.r3354769558@nixpkgs.nixlore.dev>
In-Reply-To: <448761@nixpkgs.nixlore.dev>
References: <448761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448761#pullrequestreview-3354769558
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs a CMake 4 fix now.

## `nixpkgs-review` result for [#448761](https://github.com/NixOS/nixpkgs/pull/448761)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448761  --build-args='-L'`
Commit: [`8812d824a6213f922c64e7091f08e6ab84de9675`](https://github.com/NixOS/nixpkgs/commit/8812d824a6213f922c64e7091f08e6ab84de9675) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8812d824a6213f922c64e7091f08e6ab84de9675..pull/448761/head))
Merge: [`e82100990bb2f752e58947bacab3dc85f7786394`](https://github.com/NixOS/nixpkgs/commit/e82100990bb2f752e58947bacab3dc85f7786394)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18638489568

---
### `x86_64-linux`

  :x: 1 package failed to build:

- chow-kick

---

Error logs: `x86_64-linux`

chow-kick
<pre>-- Checking for modules &#x27;webkit2gtk-4.0;gtk+-x11-3.0&#x27;
--   No package &#x27;webkit2gtk-4.0&#x27; found
--   No package &#x27;gtk+-x11-3.0&#x27; found
-- Configuring juceaide
-- Building juceaide
-- Exporting juceaide
-- Adding ChowDSP JUCE modules...
-- VERSION for JUCE: 7.0.4
-- VERSION for chowdsp_utils: 2.0.0
CMake Error at modules/chowdsp_wdf/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- chow-kick

---

Error logs: `aarch64-linux`

chow-kick
<pre>-- Checking for modules &#x27;webkit2gtk-4.0;gtk+-x11-3.0&#x27;
--   No package &#x27;webkit2gtk-4.0&#x27; found
--   No package &#x27;gtk+-x11-3.0&#x27; found
-- Configuring juceaide
-- Building juceaide
-- Exporting juceaide
-- Adding ChowDSP JUCE modules...
-- VERSION for JUCE: 7.0.4
-- VERSION for chowdsp_utils: 2.0.0
CMake Error at modules/chowdsp_wdf/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
