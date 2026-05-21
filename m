From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hydra-core: skip failing test
Date: Thu, 21 May 2026 09:27:51 +0000
Message-ID: <522572.c4506729268@nixpkgs.nixlore.dev>
In-Reply-To: <522572@nixpkgs.nixlore.dev>
References: <522572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522572#issuecomment-4506729268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522572`
Commit: `9d3598aee98336c784a3ffb7d0387c554248900a`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.kserve
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.torchrl
- vllm (python313Packages.vllm)
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 19 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- python313Packages.detectron2
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python313Packages.hydra-core
- python313Packages.hydra-joblib-launcher
- python313Packages.nocturne
- python313Packages.sam2
- python313Packages.unsloth
- python313Packages.xformers
- python314Packages.detectron2
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.hydra-core
- python314Packages.nocturne
- python314Packages.sam2
- python314Packages.xformers

---

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
