From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: fvs2 error
Date: Fri, 08 May 2026 16:36:20 +0000
Message-ID: <518129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518129
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I get this error on startup

### Steps to reproduce

Open bottles with with the created prefix

### Expected behaviour

Just work

### Screenshots

_No response_

### Relevant log output
```console
[Errno 2] Нет такого файла или каталога: 'fvs2'  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/backend/utils/threading.py", line 73, in __target
    result = self.task_func(*args, **kwargs)

  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/frontend/views/bottle_versioning.py", line 228, in _fetch
    res = self.versioning_manager.list_states(config, check_dirty=False)

  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/backend/managers/versioning.py", line 185, in list_states
    repo = FVSRepo(
        repo_path=ManagerUtils.get_bottle_path(config),
        use_compression=config.Parameters.versioning_compression,
    )

  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 48, in __init__
    self._init_repo()
    ~~~~~~~~~~~~~~~^^

  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 68, in _init_repo
    res = self._run_cmd("init", check=False)

  File "/nix/store/r1krb6rijm5pqzzp7ahvclhikp67mnrn-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 57, in _run_cmd
    return subprocess.run(cmd, cwd=self._repo_path, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, check=check)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 1991, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.20.0) 2.34.6`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518129
