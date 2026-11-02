From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-semantic-interfaces: allow build on python 3.14
Date: Mon, 02 Nov 2026 22:22:29 +0000
Message-ID: <582417.c6589969271@nixpkgs.nixlore.dev>
In-Reply-To: <582417@nixpkgs.nixlore.dev>
References: <582417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582417#issuecomment-6589969271
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582417`
Commit: `ee68c5c54cc4c470e6da3a13f12289568096e573`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.dbt-redshift
- python313Packages.dbt-redshift
- python314Packages.dbt-snowflake

  ✅ 10 packages built:

- dbt
- python313Packages.dbt-semantic-interfaces
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python314Packages.dbt-semantic-interfaces
- python314Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-bigquery
- python313Packages.dbt-snowflake

---

python314Packages.dbt-redshift
<pre>adding &#x27;dbt/include/redshift/macros/utils/listagg.sql&#x27;
adding &#x27;dbt/include/redshift/macros/utils/split_part.sql&#x27;
adding &#x27;dbt_redshift-1.9.0.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;dbt_redshift-1.9.0.dist-info/METADATA&#x27;
adding &#x27;dbt_redshift-1.9.0.dist-info/WHEEL&#x27;
adding &#x27;dbt_redshift-1.9.0.dist-info/top_level.txt&#x27;
adding &#x27;dbt_redshift-1.9.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built dbt_redshift-1.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/dbt_redshift-1.9.0...OK
Repacking wheel as ./dbt_redshift-1.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dbt_redshift-1.9.0-py3-none-any.whl
  - sqlparse&lt;0.6.0,&gt;=0.5.0 not satisfied by version 0.6.0</pre>
