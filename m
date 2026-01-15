From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Thu, 15 Jan 2026 10:37:23 +0000
Message-ID: <479434.c3754095729@nixpkgs.nixlore.dev>
In-Reply-To: <479434@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#issuecomment-3754095729
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479434`
Commit: `4aa7e6a971d4f251e4159dc24739730b178814bf`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- jasp-desktop
- python313Packages.cnvkit
- python313Packages.cnvkit.dist

  :white_check_mark: 29 packages built:

- git-unroll
- python313Packages.rchitect
- python313Packages.rchitect.dist
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-rinterface.dist
- python313Packages.rpy2-robjects
- python313Packages.rpy2-robjects.dist
- python313Packages.rpy2.dist
- python314Packages.rchitect
- python314Packages.rchitect.dist
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-rinterface.dist
- python314Packages.rpy2-robjects
- python314Packages.rpy2-robjects.dist
- python314Packages.rpy2.dist
- quarto
- radian
- radian.dist
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- spip
- vscode-extensions.reditorsupport.r

---

Error logs: `x86_64-linux`

python313Packages.cnvkit
<pre>See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_commands.py::CommandTests::test_segment_parallel - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_r.py::RTests::test_cbs - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
================= 4 failed, 64 passed, 2 deselected in 42.78s ==================</pre>
