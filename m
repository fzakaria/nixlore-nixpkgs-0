From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Wed, 03 Sep 2025 20:12:25 +0000
Message-ID: <439056.c3250626280@nixpkgs.nixlore.dev>
In-Reply-To: <439056@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#issuecomment-3250626280
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439056`
Commit: `1bb75139a1cb7fa31c9b39fc4b987a7d080c647b`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.aotriton.debug (rocmPackages_6.aotriton.debug)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)

---

Error logs: `x86_64-linux`

rocmPackages.aotriton
<pre>WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NewConnectionError(&#x27;&lt;pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff56417f0&gt;: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution&#x27;)&#x27;: /simple/filelock/
WARNING: Retrying (Retry(total=3, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NewConnectionError(&#x27;&lt;pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57d7390&gt;: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution&#x27;)&#x27;: /simple/filelock/
WARNING: Retrying (Retry(total=2, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NewConnectionError(&#x27;&lt;pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57d7610&gt;: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution&#x27;)&#x27;: /simple/filelock/
WARNING: Retrying (Retry(total=1, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NewConnectionError(&#x27;&lt;pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57d7890&gt;: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution&#x27;)&#x27;: /simple/filelock/
WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by &#x27;NewConnectionError(&#x27;&lt;pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff57d7b10&gt;: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution&#x27;)&#x27;: /simple/filelock/
ERROR: Could not find a version that satisfies the requirement filelock (from versions: none)
ERROR: No matching distribution found for filelock
CMake Error at CMakeLists.txt:141 (message):
  [AOTriton] AOTRITON_INHERIT_SYSTEM_SITE_TRITON is enabled but triton is not
  available in the virtual environment.  Please install triton or disable
  this option.  Traceback (most recent call last):

    File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
      import triton; import triton.language; print(&#x27;Triton found: &#x27;, triton.__version__)
      ^^^^^^^^^^^^^

  ModuleNotFoundError: No module named &#x27;triton&#x27;

-- Configuring incomplete, errors occurred!</pre>
