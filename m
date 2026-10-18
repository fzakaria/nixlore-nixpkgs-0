From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Sun, 18 Oct 2026 16:28:24 +0000
Message-ID: <507097.c6252294060@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#issuecomment-6252294060
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507097 --additional-package nixosTests.prometheus-exporters.podman`
Commit: `de1e9c07eb82359c61951b42f5bac7a2052f0490`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.prometheus-exporters.podman

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- prometheus-podman-exporter

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.prometheus-exporters.podman

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- prometheus-podman-exporter

---

nixosTests.prometheus-exporters.podman
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/dvn429min4lc9fa0vqsj6vniisy18z5d-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py&quot;, line 246, in _init_nspawn_environment
    subprocess.run([&quot;ln&quot;, &quot;-s&quot;, &quot;/run&quot;, &quot;/var/run&quot;], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/subprocess.py&quot;, line 555, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/subprocess.py&quot;, line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...&lt;5 lines&gt;...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/lib/python3.14/subprocess.py&quot;, line 1990, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: &#x27;ln&#x27;</pre>
