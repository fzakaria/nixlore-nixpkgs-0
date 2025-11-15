From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 2.2.5 -> 2.3.3, fix build
Date: Sat, 15 Nov 2025 01:07:37 +0000
Message-ID: <453981.c3535250830@nixpkgs.nixlore.dev>
In-Reply-To: <453981@nixpkgs.nixlore.dev>
References: <453981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453981#issuecomment-3535250830
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453981`
Commit: `3d7efa6b4e0a66c8a49a218f595b845fb592d796`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tandoor-recipes

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

tandoor-recipes
<pre>Rewriting #! /nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash -e to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_add_duplicate\)\ and\ not\ \(test_reset_inherit_space_fields\)\ and\ not\ \(test_search_count\)\ and\ not\ \(test_url_import_regex_replace\)\ and\ not\ \(test_url_validator\)\ and\ not\ \(test_delete\) --numprocesses=4
Running django-vite in production mode (no HMR)
ERROR: &#x27;fixture&#x27; is not a valid asyncio_default_fixture_loop_scope. Valid scopes are: function, class, module, package, session.
</pre>
