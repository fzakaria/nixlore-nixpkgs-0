From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vllm: 0.16.0 -> 0.18.1
Date: Wed, 01 Apr 2026 08:59:34 +0000
Message-ID: <504975.c4168605571@nixpkgs.nixlore.dev>
In-Reply-To: <504975@nixpkgs.nixlore.dev>
References: <504975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504975#issuecomment-4168605571
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the updated hash, i get:

```
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gq4vcdqcrr1ws7ws8bs8r1p963f4gbxa-python3.13-vllm-0.18.1-dist
         /nix/store/wfla0lx1jfhiy11jkgl6qb50wcq9kn6v-python3.13-vllm-0.18.1
       Last 25 log lines:
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/s0gym2m30sxycc9gwzdcganfci4ya21l-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/vllm/vllm_flash_attn/flash_attn_interface.py"
       > Running phase: patchPhase
       > applying patch /nix/store/42kfz8yqzl4xmix7666mwk0f9bjjr2rv-0002-setup.py-nix-support-respect-cmakeFlags.patch
       > patching file setup.py
       > Hunk #1 succeeded at 21 (offset 1 line).
       > Hunk #2 succeeded at 159 (offset -1 lines).
       > applying patch /nix/store/j574qy87lhs4xr4wrv4qblpdlwwwmjbh-0003-propagate-pythonpath.patch
       > patching file vllm/model_executor/models/registry.py
       > Hunk #1 succeeded at 1286 (offset 165 lines).
       > applying patch /nix/store/aiz8mwdsa1zsrjqw9rf70wr56z5jbbvg-0005-drop-intel-reqs.patch
       > patching file requirements/cpu.txt
       > Hunk #1 succeeded at 15 with fuzz 2 (offset 1 line).
       > applying patch /nix/store/ninriysqf6d7j6lsqql86jp7xqy1057j-0006-drop-rocm-extra-reqs.patch
       > patching file requirements/rocm.txt
       > Hunk #1 succeeded at 12 (offset 3 lines).
       > Hunk #2 FAILED at 10.
       > 1 out of 2 hunks FAILED -- saving rejects to file requirements/rocm.txt.rej
       For full logs, run:
         nix log /nix/store/qak6y690laz8fjprp9nrjm58xs9skgpc-python3.13-vllm-0.18.1.drv
error: Cannot build '/nix/store/qak6y690laz8fjprp9nrjm58xs9skgpc-python3.13-vllm-0.18.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gq4vcdqcrr1ws7ws8bs8r1p963f4gbxa-python3.13-vllm-0.18.1-dist
         /nix/store/wfla0lx1jfhiy11jkgl6qb50wcq9kn6v-python3.13-vllm-0.18.1
```
