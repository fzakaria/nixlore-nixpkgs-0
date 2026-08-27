From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.nginx: fix build
Date: Thu, 27 Aug 2026 19:15:45 +0000
Message-ID: <557113.c5444070261@nixpkgs.nixlore.dev>
In-Reply-To: <557113@nixpkgs.nixlore.dev>
References: <557113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557113#issuecomment-5444070261
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557113`
Commit: `d5e4dedc1b0996016da3bcdc2046a9fc08fe54aa`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- devpi-client
- devpi-client.dist
- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.devpi-server
- python313Packages.devpi-server.dist
- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist
- python314Packages.devpi-server
- python314Packages.devpi-server.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist

  :white_check_mark: 11 packages built:

- angie
- angie.doc
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginxMainline
- nginxMainline.doc
- nginxShibboleth
- nginxShibboleth.doc
- openresty
- openresty.doc
- tests.testers.lycheeLinkCheck.network

---

Error logs: `x86_64-linux`

python313Packages.devpi-server
<pre>adding &#x27;test_devpi_server/importexportdata/removedindexplugin/dataindex.json&#x27;
adding &#x27;test_devpi_server/importexportdata/removedindexplugin/user/dev/pkg/pkg-1.0.tar.gz&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/dataindex.json&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/root/dev/hello/0.9/hello-0.9.tar.gz&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_naming_scheme/root/dev/hello/sha256=ed7002b439e9ac845f22357d822bac1444730fbdb6016d3ec9432297b9ec9f73/hello-0.9.tar.gz.toxresult0&#x27;
adding &#x27;test_devpi_server/importexportdata/toxresult_upload_default/dataindex.json&#x27;
adding &#x27;devpi_server-6.19.2.dist-info/METADATA&#x27;
adding &#x27;devpi_server-6.19.2.dist-info/WHEEL&#x27;
adding &#x27;devpi_server-6.19.2.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_server-6.19.2.dist-info/top_level.txt&#x27;
adding &#x27;devpi_server-6.19.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built devpi_server-6.19.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_server-6.19.2-py3-none-any.whl
  - setuptools&lt;=81 not satisfied by version 83.0.0</pre>
