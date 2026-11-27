From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.11] magic-wormhole: 0.24.0 -> 0.25.0
Date: Fri, 27 Nov 2026 20:31:11 +0000
Message-ID: <594039.c7227583140@nixpkgs.nixlore.dev>
In-Reply-To: <594039@nixpkgs.nixlore.dev>
References: <594039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594039#issuecomment-7227583140
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594039`
Commit: `49d5e2c9f05c9078ce69412d40aab2d28385cf86`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.git-annex-adapter
- python314Packages.git-annex-adapter
- git-annex-metadata-gui

  ✅ 10 packages built:

- gnome-keysign
- magic-wormhole
- python313Packages.magic-wormhole
- git-annex (haskellPackages.git-annex)
- python314Packages.magic-wormhole
- python314Packages.datalad
- datalad
- python313Packages.datalad
- python313Packages.heudiconv
- python314Packages.heudiconv

---

python313Packages.git-annex-adapter
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4czs2mpg4na95-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4cz...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 3.97s =============</pre>

python314Packages.git-annex-adapter
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don&#x27;t call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
&gt;               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4czs2mpg4na95-git-annex-10.20260901/bin/git-annex&#x27;, &#x27;init&#x27;)&#x27; returned non-zero exit status 1.

/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py:578: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_init_annex.py::TestInitAnnexOnEmptyDir::test_init_annex_raises - subprocess.CalledProcessError: Command &#x27;(&#x27;/nix/store/6simhpf9rgwsj4liv3b4cz...
============ 1 failed, 20 passed, 1 skipped, 5 deselected in 4.36s =============</pre>
