From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dvc: fix typo
Date: Sun, 30 Nov 2025 04:27:29 +0000
Message-ID: <466435.c3592183187@nixpkgs.nixlore.dev>
In-Reply-To: <466435@nixpkgs.nixlore.dev>
References: <466435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466435#issuecomment-3592183187
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466435`
Commit: [`90c3994f3aedf41d668715de634ddd1967359187`](https://github.com/NixOS/nixpkgs/commit/90c3994f3aedf41d668715de634ddd1967359187) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90c3994f3aedf41d668715de634ddd1967359187..pull/466435/head))
Merge: [`f2c70ee797c723387150fe058b4599c9fcd0717a`](https://github.com/NixOS/nixpkgs/commit/f2c70ee797c723387150fe058b4599c9fcd0717a)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/19792825473

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 18 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist

---

Error logs: `aarch64-darwin`

python313Packages.mmengine
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/l0sb5wp6fikn1zw214fcnswfmjjl9q5g-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/c10d_logger.py&quot;, line 81, in wrapper
    return func(*args, **kwargs)
  File &quot;/nix/store/l0sb5wp6fikn1zw214fcnswfmjjl9q5g-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/c10d_logger.py&quot;, line 95, in wrapper
    func_return = func(*args, **kwargs)
  File &quot;/nix/store/l0sb5wp6fikn1zw214fcnswfmjjl9q5g-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/distributed_c10d.py&quot;, line 1762, in init_process_group
    store, rank, world_size = next(rendezvous_iterator)
                              ~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/l0sb5wp6fikn1zw214fcnswfmjjl9q5g-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/rendezvous.py&quot;, line 278, in _env_rendezvous_handler
    store = _create_c10d_store(
        master_addr, master_port, rank, world_size, timeout, use_libuv
    )
  File &quot;/nix/store/l0sb5wp6fikn1zw214fcnswfmjjl9q5g-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/distributed/rendezvous.py&quot;, line 198, in _create_c10d_store
    return TCPStore(
        host_name=hostname,
    ...&lt;5 lines&gt;...
        use_libuv=use_libuv,
    )
torch.distributed.DistNetworkError: The server socket has failed to listen on any local network address. port: 29505, useIpv6: false, code: -48, name: EADDRINUSE, message: address already in use
= 20 failed, 776 passed, 107 skipped, 104 deselected, 242 warnings in 354.66s (0:05:54) =</pre>
