From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-server: 6.19.2 -> 6.20.3
Date: Sun, 13 Sep 2026 19:57:47 +0000
Message-ID: <512249.c5655729387@nixpkgs.nixlore.dev>
In-Reply-To: <512249@nixpkgs.nixlore.dev>
References: <512249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512249#issuecomment-5655729387
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512249`
Commit: `18255b7d978deb659f9cda6ccb7ac4ffab0f6bda`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- devpi-client
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-ldap
- python314Packages.devpi-server
- python314Packages.devpi-web

---

python313Packages.devpi-server
<pre>adding &#x27;test_devpi_server/importexportdata/removedindexplugin/dataindex.json&#x27;
adding &#x27;test_devpi_server/importexportdata/removedindexplugin/user/dev/pkg/pkg-1.0.tar.gz&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/dataindex.json&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/root/dev/hello/0.9/hello-0.9.tar.gz&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/root/dev/hello/sha256=ed7002b439e9ac845f22357d822bac1444730fbdb6016d3ec9432297b9ec9f73/hello-0.9.tar.gz.toxresult0&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_upload_default/dataindex.json&#x27;
adding &#x27;devpi_server-6.20.3.dist-info/METADATA&#x27;
adding &#x27;devpi_server-6.20.3.dist-info/WHEEL&#x27;
adding &#x27;devpi_server-6.20.3.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_server-6.20.3.dist-info/top_level.txt&#x27;
adding &#x27;devpi_server-6.20.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built devpi_server-6.20.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_server-6.20.3-py3-none-any.whl
  - setuptools&lt;=81 not satisfied by version 83.0.0</pre>
