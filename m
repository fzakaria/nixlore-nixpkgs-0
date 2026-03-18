From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] python3Packages.google-cloud-*: unpin protobuf
Date: Wed, 18 Mar 2026 02:38:11 +0000
Message-ID: <500888.c4079233852@nixpkgs.nixlore.dev>
In-Reply-To: <500888@nixpkgs.nixlore.dev>
References: <500888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500888#issuecomment-4079233852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500888`
Commit: `6f1aefc163ec285aa1c8c5d46ae5f5b05c9b2995`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python314Packages.dbt-bigquery
- python314Packages.dbt-bigquery.dist
- python314Packages.wagtail-localize
- python314Packages.wagtail-localize.dist
- xeus-cling

  :white_check_mark: 135 packages built:

- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- gcp-scanner
- gcp-scanner.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-cloud-bigquery-datatransfer
- python313Packages.google-cloud-bigquery-datatransfer.dist
- python313Packages.google-cloud-bigquery-logging
- python313Packages.google-cloud-bigquery-logging.dist
- python313Packages.google-cloud-bigtable
- python313Packages.google-cloud-bigtable.dist
- python313Packages.google-cloud-container
- python313Packages.google-cloud-container.dist
- python313Packages.google-cloud-dataproc
- python313Packages.google-cloud-dataproc.dist
- python313Packages.google-cloud-datastore
- python313Packages.google-cloud-datastore.dist
- python313Packages.google-cloud-dlp
- python313Packages.google-cloud-dlp.dist
- python313Packages.google-cloud-iam-logging
- python313Packages.google-cloud-iam-logging.dist
- python313Packages.google-cloud-language
- python313Packages.google-cloud-language.dist
- python313Packages.google-cloud-netapp
- python313Packages.google-cloud-netapp.dist
- python313Packages.google-cloud-network-connectivity
- python313Packages.google-cloud-network-connectivity.dist
- python313Packages.google-cloud-redis
- python313Packages.google-cloud-redis.dist
- python313Packages.google-cloud-resource-manager
- python313Packages.google-cloud-resource-manager.dist
- python313Packages.google-cloud-secret-manager
- python313Packages.google-cloud-secret-manager.dist
- python313Packages.google-cloud-securitycenter
- python313Packages.google-cloud-securitycenter.dist
- python313Packages.google-cloud-shell
- python313Packages.google-cloud-shell.dist
- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.google-cloud-storage-control
- python313Packages.google-cloud-storage-control.dist
- python313Packages.google-cloud-tasks
- python313Packages.google-cloud-tasks.dist
- python313Packages.google-cloud-trace
- python313Packages.google-cloud-trace.dist
- python313Packages.google-cloud-translate
- python313Packages.google-cloud-translate.dist
- python313Packages.google-cloud-videointelligence
- python313Packages.google-cloud-videointelligence.dist
- python313Packages.google-cloud-vpc-access
- python313Packages.google-cloud-vpc-access.dist
- python313Packages.google-cloud-webrisk
- python313Packages.google-cloud-webrisk.dist
- python313Packages.google-cloud-websecurityscanner
- python313Packages.google-cloud-websecurityscanner.dist
- python313Packages.google-cloud-workflows
- python313Packages.google-cloud-workflows.dist
- python313Packages.google-cloud-workstations
- python313Packages.google-cloud-workstations.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.google-cloud-bigquery-datatransfer
- python314Packages.google-cloud-bigquery-datatransfer.dist
- python314Packages.google-cloud-bigquery-logging
- python314Packages.google-cloud-bigquery-logging.dist
- python314Packages.google-cloud-bigtable
- python314Packages.google-cloud-bigtable.dist
- python314Packages.google-cloud-container
- python314Packages.google-cloud-container.dist
- python314Packages.google-cloud-dataproc
- python314Packages.google-cloud-dataproc.dist
- python314Packages.google-cloud-datastore
- python314Packages.google-cloud-datastore.dist
- python314Packages.google-cloud-dlp
- python314Packages.google-cloud-dlp.dist
- python314Packages.google-cloud-iam-logging
- python314Packages.google-cloud-iam-logging.dist
- python314Packages.google-cloud-language
- python314Packages.google-cloud-language.dist
- python314Packages.google-cloud-netapp
- python314Packages.google-cloud-netapp.dist
- python314Packages.google-cloud-network-connectivity
- python314Packages.google-cloud-network-connectivity.dist
- python314Packages.google-cloud-redis
- python314Packages.google-cloud-redis.dist
- python314Packages.google-cloud-resource-manager
- python314Packages.google-cloud-resource-manager.dist
- python314Packages.google-cloud-secret-manager
- python314Packages.google-cloud-secret-manager.dist
- python314Packages.google-cloud-securitycenter
- python314Packages.google-cloud-securitycenter.dist
- python314Packages.google-cloud-shell
- python314Packages.google-cloud-shell.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.google-cloud-storage-control
- python314Packages.google-cloud-storage-control.dist
- python314Packages.google-cloud-tasks
- python314Packages.google-cloud-tasks.dist
- python314Packages.google-cloud-trace
- python314Packages.google-cloud-trace.dist
- python314Packages.google-cloud-translate
- python314Packages.google-cloud-translate.dist
- python314Packages.google-cloud-videointelligence
- python314Packages.google-cloud-videointelligence.dist
- python314Packages.google-cloud-vpc-access
- python314Packages.google-cloud-vpc-access.dist
- python314Packages.google-cloud-webrisk
- python314Packages.google-cloud-webrisk.dist
- python314Packages.google-cloud-websecurityscanner
- python314Packages.google-cloud-websecurityscanner.dist
- python314Packages.google-cloud-workflows
- python314Packages.google-cloud-workflows.dist
- python314Packages.google-cloud-workstations
- python314Packages.google-cloud-workstations.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/s81rc0n4pm6xhjd4g2qp5pmxd12bzwzd-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/nkcywbhk0jyb7ab5yl12skjr2n3jw4ab-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/s81rc0n4pm6xhjd4g2qp5pmxd12bzwzd-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/nkcywbhk0jyb7ab5yl12skjr2n3jw4ab-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/3gddxramavl9dm6cf2z5lqrrd5162h33-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>
