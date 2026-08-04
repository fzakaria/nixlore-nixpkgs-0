From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] arrow-adbc: 23 -> 24
Date: Tue, 04 Aug 2026 22:43:25 +0000
Message-ID: <548715.c5185430147@nixpkgs.nixlore.dev>
In-Reply-To: <548715@nixpkgs.nixlore.dev>
References: <548715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548715#issuecomment-5185430147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548715`
Commit: `855563e593d57bd7510a2e929d215b6f4fdfad27`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.adbc-driver-bigquery
- python313Packages.adbc-driver-snowflake
- python314Packages.adbc-driver-bigquery
- python314Packages.adbc-driver-snowflake

  :white_check_mark: 9 packages built:

- arrow-adbc
- python313Packages.adbc-driver-flightsql
- python313Packages.adbc-driver-manager
- python313Packages.adbc-driver-postgresql
- python313Packages.adbc-driver-sqlite
- python314Packages.adbc-driver-flightsql
- python314Packages.adbc-driver-manager
- python314Packages.adbc-driver-postgresql
- python314Packages.adbc-driver-sqlite

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.adbc-driver-bigquery
- python313Packages.adbc-driver-snowflake
- python314Packages.adbc-driver-bigquery
- python314Packages.adbc-driver-snowflake

  :white_check_mark: 9 packages built:

- arrow-adbc
- python313Packages.adbc-driver-flightsql
- python313Packages.adbc-driver-manager
- python313Packages.adbc-driver-postgresql
- python313Packages.adbc-driver-sqlite
- python314Packages.adbc-driver-flightsql
- python314Packages.adbc-driver-manager
- python314Packages.adbc-driver-postgresql
- python314Packages.adbc-driver-sqlite

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.adbc-driver-bigquery
- python313Packages.adbc-driver-snowflake
- python314Packages.adbc-driver-bigquery
- python314Packages.adbc-driver-snowflake

  :white_check_mark: 9 packages built:

- arrow-adbc
- python313Packages.adbc-driver-flightsql
- python313Packages.adbc-driver-manager
- python313Packages.adbc-driver-postgresql
- python313Packages.adbc-driver-sqlite
- python314Packages.adbc-driver-flightsql
- python314Packages.adbc-driver-manager
- python314Packages.adbc-driver-postgresql
- python314Packages.adbc-driver-sqlite

---

python313Packages.adbc-driver-bigquery
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/y9dk5530djfidy6sb9l6yyvfpdk1c7xn-adbc_driver_bigquery-1.11.0.tar.gz
source root is adbc_driver_bigquery-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192132 of file &quot;adbc_driver_bigquery-1.11.0/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
cp: cannot stat &#x27;/nix/store/1wb78fslacsadd2s0a1nv96ihkkw7wz7-arrow-adbc-24/lib/libadbc_driver_bigquery.so&#x27;: No such file or directory</pre>

python313Packages.adbc-driver-snowflake
<pre>Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/qqhc32w0wzlaqqj5h4jpiagbnmp37km8-adbc_driver_snowflake-1.11.0.tar.gz
source root is adbc_driver_snowflake-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192133 of file &quot;adbc_driver_snowflake-1.11.0/setup.cfg&quot;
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
cp: cannot stat &#x27;/nix/store/1wb78fslacsadd2s0a1nv96ihkkw7wz7-arrow-adbc-24/lib/libadbc_driver_snowflake.so&#x27;: No such file or directory</pre>

---

python313Packages.adbc-driver-bigquery
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/y9dk5530djfidy6sb9l6yyvfpdk1c7xn-adbc_driver_bigquery-1.11.0.tar.gz
source root is adbc_driver_bigquery-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192132 of file &quot;adbc_driver_bigquery-1.11.0/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
cp: cannot stat &#x27;/nix/store/qcignk01a6rrqcf0r2c9i8qm8m56fxs1-arrow-adbc-24/lib/libadbc_driver_bigquery.so&#x27;: No such file or directory</pre>

python313Packages.adbc-driver-snowflake
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/qqhc32w0wzlaqqj5h4jpiagbnmp37km8-adbc_driver_snowflake-1.11.0.tar.gz
source root is adbc_driver_snowflake-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192133 of file &quot;adbc_driver_snowflake-1.11.0/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
cp: cannot stat &#x27;/nix/store/qcignk01a6rrqcf0r2c9i8qm8m56fxs1-arrow-adbc-24/lib/libadbc_driver_snowflake.so&#x27;: No such file or directory</pre>

---

python313Packages.adbc-driver-bigquery
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/y9dk5530djfidy6sb9l6yyvfpdk1c7xn-adbc_driver_bigquery-1.11.0.tar.gz
source root is adbc_driver_bigquery-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192132 of file &quot;adbc_driver_bigquery-1.11.0/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
cp: cannot stat &#x27;/nix/store/84p59x6m0gm7sq6xhfnfb0rj881rdh7k-arrow-adbc-24/lib/libadbc_driver_bigquery.dylib&#x27;: No such file or directory</pre>

python313Packages.adbc-driver-snowflake
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/qqhc32w0wzlaqqj5h4jpiagbnmp37km8-adbc_driver_snowflake-1.11.0.tar.gz
source root is adbc_driver_snowflake-1.11.0
setting SOURCE_DATE_EPOCH to timestamp 1775192133 of file &quot;adbc_driver_snowflake-1.11.0/setup.cfg&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
cp: cannot stat &#x27;/nix/store/84p59x6m0gm7sq6xhfnfb0rj881rdh7k-arrow-adbc-24/lib/libadbc_driver_snowflake.dylib&#x27;: No such file or directory</pre>
