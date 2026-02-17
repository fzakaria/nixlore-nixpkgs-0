From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.typer: 0.21.2 -> 0.22.0 -> 0.24.0, drop typer-slim
Date: Tue, 17 Feb 2026 16:08:16 +0000
Message-ID: <491060.c3915598914@nixpkgs.nixlore.dev>
In-Reply-To: <491060@nixpkgs.nixlore.dev>
References: <491060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491060#issuecomment-3915598914
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491060 -p jj-pre-push -p python3Packages.sphinx-autodoc2 -p python3Packages.typer-injector -p python3Packages.weasel`
Commit: [`f8dd6bd3840f3f2a37a29da90fca8186cc5bd474`](https://github.com/NixOS/nixpkgs/commit/f8dd6bd3840f3f2a37a29da90fca8186cc5bd474) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8dd6bd3840f3f2a37a29da90fca8186cc5bd474..pull/491060/head))
Merge: [`419b756df4837c8d4e2cfb06cbfd7a8fb246aeda`](https://github.com/NixOS/nixpkgs/commit/419b756df4837c8d4e2cfb06cbfd7a8fb246aeda)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22105610458

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- jj-pre-push
- jj-pre-push.dist (jj-pre-push.dist.dist)
- python3Packages.sphinx-autodoc2
- python3Packages.sphinx-autodoc2.dist (python3Packages.sphinx-autodoc2.dist.dist)
- python3Packages.typer-injector
- python3Packages.typer-injector.dist (python3Packages.typer-injector.dist.dist)
- python3Packages.weasel
- python3Packages.weasel.dist (python3Packages.weasel.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- jj-pre-push
- jj-pre-push.dist (jj-pre-push.dist.dist)
- python3Packages.sphinx-autodoc2
- python3Packages.sphinx-autodoc2.dist (python3Packages.sphinx-autodoc2.dist.dist)
- python3Packages.typer-injector
- python3Packages.typer-injector.dist (python3Packages.typer-injector.dist.dist)
- python3Packages.weasel
- python3Packages.weasel.dist (python3Packages.weasel.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- jj-pre-push
- jj-pre-push.dist (jj-pre-push.dist.dist)

  :white_check_mark: 6 packages built:

- python3Packages.sphinx-autodoc2
- python3Packages.sphinx-autodoc2.dist (python3Packages.sphinx-autodoc2.dist.dist)
- python3Packages.typer-injector
- python3Packages.typer-injector.dist (python3Packages.typer-injector.dist.dist)
- python3Packages.weasel
- python3Packages.weasel.dist (python3Packages.weasel.dist.dist)

---

Error logs: `x86_64-darwin`

jj-pre-push
<pre>│   106 │   &quot;&quot;&quot;Get the shell that the supplied pid or os.getpid() is running i │
│   107 │   pid = str(pid or os.getpid())                                      │
│ ❱ 108 │   for proc_args, _, _ in _iter_process_parents(pid, max_depth):      │
│   109 │   │   shell = _get_shell(*proc_args)                                 │
│   110 │   │   if shell:                                                      │
│   111 │   │   │   return shell                                               │
│                                                                              │
│ /nix/store/2ihb6g4k81rzz6iwyixz6xh37x8jnqr4-python3.13-shellingham-1.5.4/lib │
│ /python3.13/site-packages/shellingham/posix/ps.py:20 in iter_process_parents │
│                                                                              │
│   17 │   except OSError as e:  # Python 2-compatible FileNotFoundError.      │
│   18 │   │   if e.errno != errno.ENOENT:                                     │
│   19 │   │   │   raise                                                       │
│ ❱ 20 │   │   raise PsNotAvailable(&quot;ps not found&quot;)                            │
│   21 │   except subprocess.CalledProcessError as e:                          │
│   22 │   │   # `ps` can return 1 if the process list is completely empty.    │
│   23 │   │   # (sarugaku/shellingham#15)                                     │
╰──────────────────────────────────────────────────────────────────────────────╯
PsNotAvailable: ps not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/jn3glcnf4mcb35rna0zwc3p4n4s0nhg7-jj-pre-push-0.3.3/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- jj-pre-push
- jj-pre-push.dist (jj-pre-push.dist.dist)

  :white_check_mark: 6 packages built:

- python3Packages.sphinx-autodoc2
- python3Packages.sphinx-autodoc2.dist (python3Packages.sphinx-autodoc2.dist.dist)
- python3Packages.typer-injector
- python3Packages.typer-injector.dist (python3Packages.typer-injector.dist.dist)
- python3Packages.weasel
- python3Packages.weasel.dist (python3Packages.weasel.dist.dist)

---

Error logs: `aarch64-darwin`

jj-pre-push
<pre>│   106 │   &quot;&quot;&quot;Get the shell that the supplied pid or os.getpid() is running i │
│   107 │   pid = str(pid or os.getpid())                                      │
│ ❱ 108 │   for proc_args, _, _ in _iter_process_parents(pid, max_depth):      │
│   109 │   │   shell = _get_shell(*proc_args)                                 │
│   110 │   │   if shell:                                                      │
│   111 │   │   │   return shell                                               │
│                                                                              │
│ /nix/store/p6a5pi2lixszd3jw7f31k4hnpqqgdnr4-python3.13-shellingham-1.5.4/lib │
│ /python3.13/site-packages/shellingham/posix/ps.py:20 in iter_process_parents │
│                                                                              │
│   17 │   except OSError as e:  # Python 2-compatible FileNotFoundError.      │
│   18 │   │   if e.errno != errno.ENOENT:                                     │
│   19 │   │   │   raise                                                       │
│ ❱ 20 │   │   raise PsNotAvailable(&quot;ps not found&quot;)                            │
│   21 │   except subprocess.CalledProcessError as e:                          │
│   22 │   │   # `ps` can return 1 if the process list is completely empty.    │
│   23 │   │   # (sarugaku/shellingham#15)                                     │
╰──────────────────────────────────────────────────────────────────────────────╯
PsNotAvailable: ps not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/063xs8l9bqm27w7byq27m5lrsxcdgg51-jj-pre-push-0.3.3/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>
