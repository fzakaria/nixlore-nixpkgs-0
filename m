From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chipsec: 1.13.20 -> 2.0.9
Date: Mon, 26 Oct 2026 22:06:18 +0000
Message-ID: <579402.c6428452594@nixpkgs.nixlore.dev>
In-Reply-To: <579402@nixpkgs.nixlore.dev>
References: <579402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579402#issuecomment-6428452594
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579402`
Commit: `78f2b695f152133c5a9c9e06835460d53170639d`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- linuxPackages_xanmod_stable.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_latest.chipsec)
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_7_3.chipsec)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxKernel.packages.linux_7_2.chipsec

  ✅ 6 packages built:

- chipsec
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_12.chipsec
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages.chipsec (linuxKernel.packages.linux_6_18.chipsec)

---

linuxPackages_xanmod_stable.chipsec
<pre>  File &quot;/nix/store/d13f804szzqg28s2i8rbqwlcz2wg63w9-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/d13f804szzqg28s2i8rbqwlcz2wg63w9-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 132, in run
  File &quot;&lt;string&gt;&quot;, line 89, in _build_linux_driver
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py&quot;, line 473, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-C&#x27;, &#x27;/build/source/build/lib.linux-x86_64-cpython-314/drivers/linux&#x27;]&#x27; returned non-zero exit status 2.

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
