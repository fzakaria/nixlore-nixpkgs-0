From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.lldb: update gnu-install-dirs.patch to fix build
Date: Wed, 16 Sep 2026 16:12:26 +0000
Message-ID: <560655.c5700698488@nixpkgs.nixlore.dev>
In-Reply-To: <560655@nixpkgs.nixlore.dev>
References: <560655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560655#issuecomment-5700698488
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560655`
Commit: `2a0c7bd88d737aec53766f69891d46ea680fff12`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- llvmPackages_23.lldb-manpages

  :white_check_mark: 2 packages built:

- llvmPackages_23.lldb
- llvmPackages_23.lldbPlugins.llef

---

llvmPackages_23.lldb-manpages
<pre>      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 611, in eval_config_file
        raise ConfigError(msg % traceback.format_exc()) from exc
    sphinx.errors.ConfigError: There is a programmable error in your configuration file:

    Traceback (most recent call last):
      File &quot;/nix/store/0bxmpxci4rqdx3xyzd1f00im3pd20d5q-python3.14-sphinx-9.1.0/lib/python3.14/site-packages/sphinx/config.py&quot;, line 596, in eval_config_file
        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/build/lldb-src-23.1.0/lldb/docs/conf.py&quot;, line 17, in &lt;module&gt;
        from llvm_sphinx import *  # see llvm-project/utils/docs/README.md
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    ModuleNotFoundError: No module named &#x27;llvm_sphinx&#x27;

The full traceback has been saved in:
/build/sphinx-err-xh4ke3kd.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
ninja: build stopped: subcommand failed.</pre>
