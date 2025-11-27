From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchdata: disable test that times out on Darwin
Date: Thu, 27 Nov 2025 01:28:33 +0000
Message-ID: <465432.c3583868614@nixpkgs.nixlore.dev>
In-Reply-To: <465432@nixpkgs.nixlore.dev>
References: <465432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465432#issuecomment-3583868614
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465432`
Commit: `9f16d5ad7812ee5f58b8e0c524b3589714505519`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 4 packages built:

- python312Packages.torchdata
- python312Packages.torchdata.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist

---

Error logs: `aarch64-darwin`

python312Packages.torchtune
<pre>stripping (with command strip and flags -S) in  /nix/store/fyfdlbh0wsdaj856hr2k937dcl9fs2f8-python3.12-torchtune-0.6.1/lib /nix/store/fyfdlbh0wsdaj856hr2k937dcl9fs2f8-python3.12-torchtune-0.6.1/bin
checking for references to /nix/var/nix/builds/nix-build-python3.12-torchtune-0.6.1.drv-0/b/ in /nix/store/3s9prbkx3j36iy46pab56794a2k8yhby-python3.12-torchtune-0.6.1-dist...
patching script interpreter paths in /nix/store/3s9prbkx3j36iy46pab56794a2k8yhby-python3.12-torchtune-0.6.1-dist
Rewriting #!/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/bin/python3.12 to #!/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12
wrapping `/nix/store/fyfdlbh0wsdaj856hr2k937dcl9fs2f8-python3.12-torchtune-0.6.1/bin/tune&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchtune
W1127 01:28:13.400000 25087 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
/nix/store/lp1hdx57dvizgnja84v1rg1x5hbhzw6b-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 25087 Segmentation fault: 11     ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/bin/python3.12 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python313Packages.torchtune
<pre>stripping (with command strip and flags -S) in  /nix/store/aja5h68wmbmydk1502x09rigly7568mp-python3.13-torchtune-0.6.1/lib /nix/store/aja5h68wmbmydk1502x09rigly7568mp-python3.13-torchtune-0.6.1/bin
checking for references to /nix/var/nix/builds/nix-build-python3.13-torchtune-0.6.1.drv-0/b/ in /nix/store/8mpihljjr66ad6325qi4fr5zgh3d3p9p-python3.13-torchtune-0.6.1-dist...
patching script interpreter paths in /nix/store/8mpihljjr66ad6325qi4fr5zgh3d3p9p-python3.13-torchtune-0.6.1-dist
Rewriting #!/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 to #!/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9
wrapping `/nix/store/aja5h68wmbmydk1502x09rigly7568mp-python3.13-torchtune-0.6.1/bin/tune&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torchtune
W1127 01:28:26.309000 26224 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
/nix/store/kndkyd1azzqfsab9dxy0gv6xbjqfsj9n-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 26224 Segmentation fault: 11     ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
