From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python313Packages.ptpython`: `ptipython` doesn't work
Date: Mon, 22 Dec 2025 02:38:09 +0000
Message-ID: <473144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473144
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

while `ptpython` works as usual, [`ptipython`](https://github.com/prompt-toolkit/ptpython/tree/3.0.32?tab=readme-ov-file#ipython-support) doesn't, even with `ipython` in `PATH`

### Steps to reproduce

`nix shell --debug github:NixOS/nixpkgs/c6245e8#python3Packages.{ipython,ptpython} --command ptipython`

### Expected behaviour

`ptipython` successfully spawns interactive shell

### Screenshots

_No response_

### Relevant log output

```console
> nix shell --debug github:NixOS/nixpkgs/c6245e8#python3Packages.{ipython,ptpython} --command ptipython

evaluating file '«nix-internal»/derivation-internal.nix'
evaluating derivation 'github:NixOS/nixpkgs/c6245e8#python3Packages.ipython'...
using cache entry 'file:{"name":"source","store":"/nix/store","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/c6245e8"}' -> '{"etag":"W/\"8e94c8f29c61d81cc6e247cf1a5fde7b21e6fd4b5e8cd252fc6731e132a49bfc\"","storePath":"avibkyi77wa96w64c99jgg4nin2rl7xf-source","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/c6245e8"}'
performing daemon worker op: 11
acquiring write lock on '/nix/var/nix/temproots/72599'
performing daemon worker op: 1
using cache entry 'file:{"name":"source","store":"/nix/store","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/c6245e8"}' -> '{"etag":"W/\"8e94c8f29c61d81cc6e247cf1a5fde7b21e6fd4b5e8cd252fc6731e132a49bfc\"","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/c6245e8"}', '/nix/store/avibkyi77wa96w64c99jgg4nin2rl7xf-source'
performing daemon worker op: 1
HEAD revision for 'github:NixOS/nixpkgs/c6245e8' is c6245e83d836d0433170a16eb185cefe0572f8b8
using cache entry 'gitRevToTreeHash:{"rev":"c6245e83d836d0433170a16eb185cefe0572f8b8"}' -> '{"treeHash":"d0a17e843d36ef5a66519fa7af05f9110aab28e6"}'
using cache entry 'gitRevToLastModified:{"rev":"c6245e83d836d0433170a16eb185cefe0572f8b8"}' -> '{"lastModified":1766070988}'
got tree '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/' from 'github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8'
evaluating file '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/flake.nix'
using cache entry 'fetchToStore:{"fingerprint":"c6245e83d836d0433170a16eb185cefe0572f8b8","method":"nar","name":"source","path":"/","store":"/nix/store"}' -> '{"storePath":"24b29jfv23y9mh5ib7a5yljcgm0n65kw-source"}'
performing daemon worker op: 11
performing daemon worker op: 1
using cache entry 'fetchToStore:{"fingerprint":"c6245e83d836d0433170a16eb185cefe0572f8b8","method":"nar","name":"source","path":"/","store":"/nix/store"}' -> 'null', '/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source'
store path cache hit for '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/'
performing daemon worker op: 26
evaluating file '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/flake.nix'
performing daemon worker op: 19
old lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
computing lock file node ''
new lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
trying flake output attribute 'packages.x86_64-linux.python3Packages.ipython'
using cached attrset attribute ''
trying flake output attribute 'legacyPackages.x86_64-linux.python3Packages.ipython'
trying flake output attribute 'python3Packages.ipython'
using cached attrset attribute ''
using cached string attribute 'legacyPackages.x86_64-linux.python3Packages.ipython.type'
using cached string attribute 'legacyPackages.x86_64-linux.python3Packages.ipython.drvPath'
performing daemon worker op: 1
using cached list of strings attribute 'legacyPackages.x86_64-linux.python3Packages.ipython.meta.outputsToInstall'
evaluating derivation 'github:NixOS/nixpkgs/c6245e8#python3Packages.ptpython'...
mapping 'github:NixOS/nixpkgs/c6245e8' to previously seen input 'github:NixOS/nixpkgs/c6245e8' -> 'github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8
got tree '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/' from 'github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8'
using cache entry 'fetchToStore:{"fingerprint":"c6245e83d836d0433170a16eb185cefe0572f8b8","method":"nar","name":"source","path":"/","store":"/nix/store"}' -> '{"storePath":"24b29jfv23y9mh5ib7a5yljcgm0n65kw-source"}'
performing daemon worker op: 11
using cache entry 'fetchToStore:{"fingerprint":"c6245e83d836d0433170a16eb185cefe0572f8b8","method":"nar","name":"source","path":"/","store":"/nix/store"}' -> 'null', '/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source'
store path cache hit for '«github:NixOS/nixpkgs/c6245e83d836d0433170a16eb185cefe0572f8b8»/'
performing daemon worker op: 19
old lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
computing lock file node ''
new lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
trying flake output attribute 'packages.x86_64-linux.python3Packages.ptpython'
using cached attrset attribute ''
trying flake output attribute 'legacyPackages.x86_64-linux.python3Packages.ptpython'
trying flake output attribute 'python3Packages.ptpython'
using cached attrset attribute ''
using cached string attribute 'legacyPackages.x86_64-linux.python3Packages.ptpython.type'
using cached string attribute 'legacyPackages.x86_64-linux.python3Packages.ptpython.drvPath'
performing daemon worker op: 1
using cached list of strings attribute 'legacyPackages.x86_64-linux.python3Packages.ptpython.meta.outputsToInstall'
performing daemon worker op: 40
querying info about missing paths...
starting pool of 24 threads
reaping 1 worker threads
performing daemon worker op: 46
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': created outer
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': woken up
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': created outer
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': woken up
querying info about missing paths...
starting pool of 24 threads
reaping 1 worker threads
entered goal loop
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': need to load derivation from file
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': already have drv '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' for '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv', can go straight to building
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': outer load and build derivation
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': return_value(Co&&)
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': have derivation, will kick off derivations goals per wanted output
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': created
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': woken up
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': need to load derivation from file
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': already have drv '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' for '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv', can go straight to building
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': outer load and build derivation
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': return_value(Co&&)
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': have derivation, will kick off derivations goals per wanted output
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': created
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': woken up
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': have derivation
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': done
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': waitee 'getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv'' done; 0 left
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': woken up
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': in final_awaiter
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': have derivation
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': done
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': waitee 'getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv'' done; 0 left
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': woken up
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': in final_awaiter
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': outer build done
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': done
getting output 'out' from derivation '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv': goal destroyed
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': outer build done
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': done
getting output 'out' from derivation '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv': goal destroyed
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': in final_awaiter
obtaining derivation from '/nix/store/m8s6nczbksc6700x2fmn7a6mrimn7jy9-python3.13-ptpython-3.0.32.drv' and then building outputs 'out': goal destroyed
obtaining derivation from '/nix/store/7wk1nqqmjcgj63axx44l9ix6ackxgss2-python3.13-ipython-9.5.0.drv' and then building outputs 'out': goal destroyed
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
performing daemon worker op: 1
IPython not found. Please install IPython (pip install ipython).
```

### Additional context

the issue seems to be caused by [`ptpython` not being able to import `ipython` library](https://github.com/prompt-toolkit/ptpython/blob/73a12553640280d01d576c080c589ec0fd099f05/src/ptpython/entry_points/run_ptipython.py#L15-L24)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33pre20251107_479b6b73`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

### Notify maintainers

@mlieberman85

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473144
