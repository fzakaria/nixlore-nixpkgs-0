From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Tue, 24 Feb 2026 00:22:23 +0000
Message-ID: <491152.c3948132506@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3948132506
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491152`
Commit: `1ba93cf24eabbf15db9ee49c3d44b28e01653633`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.jupysql
- python313Packages.jupysql.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupysql
<pre>    import sql.connection
  File &quot;/nix/store/ix1r8s2vp9znh6m1fzng5z5c3wixllsj-python3.13-jupysql-0.11.1/lib/python3.13/site-packages/sql/connection/__init__.py&quot;, line 1, in &lt;module&gt;
    from sql.connection.connection import (
    ...&lt;10 lines&gt;...
    )
  File &quot;/nix/store/ix1r8s2vp9znh6m1fzng5z5c3wixllsj-python3.13-jupysql-0.11.1/lib/python3.13/site-packages/sql/connection/connection.py&quot;, line 20, in &lt;module&gt;
    from sql.run.sparkdataframe import handle_spark_dataframe
  File &quot;/nix/store/ix1r8s2vp9znh6m1fzng5z5c3wixllsj-python3.13-jupysql-0.11.1/lib/python3.13/site-packages/sql/run/sparkdataframe.py&quot;, line 3, in &lt;module&gt;
    from pyspark.sql.connect.dataframe import DataFrame as CDataFrame
  File &quot;/nix/store/61g74jai4bpdfnsrd4s9b38xmk71niy0-python3.13-pyspark-4.1.1/lib/python3.13/site-packages/pyspark/sql/connect/dataframe.py&quot;, line 28, in &lt;module&gt;
    check_dependencies(__name__)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/61g74jai4bpdfnsrd4s9b38xmk71niy0-python3.13-pyspark-4.1.1/lib/python3.13/site-packages/pyspark/sql/connect/utils.py&quot;, line 38, in check_dependencies
    require_minimum_grpcio_status_version()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/61g74jai4bpdfnsrd4s9b38xmk71niy0-python3.13-pyspark-4.1.1/lib/python3.13/site-packages/pyspark/sql/connect/utils.py&quot;, line 75, in require_minimum_grpcio_status_version
    raise PySparkImportError(
    ...&lt;5 lines&gt;...
    ) from error
pyspark.errors.exceptions.base.PySparkImportError: [PACKAGE_NOT_INSTALLED] grpcio-status &gt;= 1.48.1 must be installed; however, it was not found.</pre>

python314Packages.jupysql
<pre>    import sql.connection
  File &quot;/nix/store/rmvj7nainz4cfhbfhn411l1aj8gg6kpr-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/connection/__init__.py&quot;, line 1, in &lt;module&gt;
    from sql.connection.connection import (
    ...&lt;10 lines&gt;...
    )
  File &quot;/nix/store/rmvj7nainz4cfhbfhn411l1aj8gg6kpr-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/connection/connection.py&quot;, line 20, in &lt;module&gt;
    from sql.run.sparkdataframe import handle_spark_dataframe
  File &quot;/nix/store/rmvj7nainz4cfhbfhn411l1aj8gg6kpr-python3.14-jupysql-0.11.1/lib/python3.14/site-packages/sql/run/sparkdataframe.py&quot;, line 3, in &lt;module&gt;
    from pyspark.sql.connect.dataframe import DataFrame as CDataFrame
  File &quot;/nix/store/a6vphg4z8ldxk0p1lm83jb9wh38qkwln-python3.14-pyspark-4.1.1/lib/python3.14/site-packages/pyspark/sql/connect/dataframe.py&quot;, line 28, in &lt;module&gt;
    check_dependencies(__name__)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/a6vphg4z8ldxk0p1lm83jb9wh38qkwln-python3.14-pyspark-4.1.1/lib/python3.14/site-packages/pyspark/sql/connect/utils.py&quot;, line 38, in check_dependencies
    require_minimum_grpcio_status_version()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/a6vphg4z8ldxk0p1lm83jb9wh38qkwln-python3.14-pyspark-4.1.1/lib/python3.14/site-packages/pyspark/sql/connect/utils.py&quot;, line 75, in require_minimum_grpcio_status_version
    raise PySparkImportError(
    ...&lt;5 lines&gt;...
    ) from error
pyspark.errors.exceptions.base.PySparkImportError: [PACKAGE_NOT_INSTALLED] grpcio-status &gt;= 1.48.1 must be installed; however, it was not found.</pre>
