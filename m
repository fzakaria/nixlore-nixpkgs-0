From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 2.11.1 -> 2.11.3
Date: Wed, 27 Aug 2025 04:27:45 +0000
Message-ID: <437375.c3226696680@nixpkgs.nixlore.dev>
In-Reply-To: <437375@nixpkgs.nixlore.dev>
References: <437375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437375#issuecomment-3226696680
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437375`
Commit: [`0dafeb860c77299440192121585f07c8ac2ee9a7`](https://github.com/NixOS/nixpkgs/commit/0dafeb860c77299440192121585f07c8ac2ee9a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dafeb860c77299440192121585f07c8ac2ee9a7..pull/437375/head))
Merge: [`470c19fd238d93f5176c9182193a84931a72bca0`](https://github.com/NixOS/nixpkgs/commit/470c19fd238d93f5176c9182193a84931a72bca0)

Logs: https://github.com/brianmcgillion/nixpkgs-review-gha/actions/runs/17257145326

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---

Error logs: `x86_64-darwin`

python312Packages.fastmcp
<pre>Rewriting #!/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/bin/python3.12 to #!/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11
wrapping `/nix/store/3h1hwx8b9dwmnqs8b97iw8vrn07y1z09-python3.12-fastmcp-2.11.1/bin/fastmcp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 17 seconds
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
Check whether the following modules can be imported: fastmcp
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/auth/test_oauth_client.py&quot; does not match any paths. Aborting</pre>

python313Packages.fastmcp
<pre>Rewriting #!/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/bin/python3.13 to #!/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6
wrapping `/nix/store/rczb0pibskzzxbbrqmdsg3g8hp1xwsyh-python3.13-fastmcp-2.11.1/bin/fastmcp&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 17 seconds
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
Check whether the following modules can be imported: fastmcp
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/auth/test_oauth_client.py&quot; does not match any paths. Aborting</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastmcp
<pre>patching script interpreter paths in /nix/store/7xsrivqvkxlhhs4gsqfkirpq9v1hfx2j-python3.12-fastmcp-2.11.1-dist
Rewriting #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 to #!/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11
wrapping `/nix/store/ixqvsfrb74xxhmhig5cl5phwkhllji7n-python3.12-fastmcp-2.11.1/bin/fastmcp&#x27;...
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
Check whether the following modules can be imported: fastmcp
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/auth/test_oauth_client.py&quot; does not match any paths. Aborting</pre>

python313Packages.fastmcp
<pre>patching script interpreter paths in /nix/store/6pra54dy6lvhandqw9cnbx0s356g8525-python3.13-fastmcp-2.11.1-dist
Rewriting #!/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3.13 to #!/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6
wrapping `/nix/store/kdzkga5sr9qb4m39dnfv7ppxw81zan9f-python3.13-fastmcp-2.11.1/bin/fastmcp&#x27;...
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
Check whether the following modules can be imported: fastmcp
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/auth/test_oauth_client.py&quot; does not match any paths. Aborting</pre>
