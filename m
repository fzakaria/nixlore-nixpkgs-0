From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use pname and version
Date: Tue, 11 Nov 2025 20:57:26 +0000
Message-ID: <460481.c3518702074@nixpkgs.nixlore.dev>
In-Reply-To: <460481@nixpkgs.nixlore.dev>
References: <460481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460481#issuecomment-3518702074
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460481`
Commit: `2e225bb93d3c0790fc1373cddbbdacc5029d9ad5`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- gpx-viewer
- libchamplain
- libchamplain.dev
- libchamplain.devdoc

  :x: 4 packages failed to build:

- python312Packages.monosat
- python312Packages.monosat.dist
- python313Packages.monosat
- python313Packages.monosat.dist

  :white_check_mark: 65 packages built:

- beneath-a-steel-sky
- broken-sword-25
- budgie-control-center
- budgie-control-center.debug
- buzztrax
- caribou
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clutter
- clutter-gst
- clutter-gst.dev
- clutter-gtk
- clutter-gtk.dev
- clutter.dev
- drascula-the-vampire-strikes-back
- dreamweb
- edukai
- eduli (moeli)
- flight-of-the-amazon-queen
- geeqie
- gnome-2048
- gthumb
- gweled
- haskellPackages.gi-clutter
- haskellPackages.gi-clutter.doc
- hol
- jnr-posix
- libchamplain_libsoup3
- libchamplain_libsoup3.dev
- libchamplain_libsoup3.devdoc
- lifeograph
- lightdm-enso-os-greeter
- linuxKernel.packages.linux_5_10.acpi_call
- linuxKernel.packages.linux_5_15.acpi_call
- linuxKernel.packages.linux_6_1.acpi_call
- linuxPackages.acpi_call (linuxKernel.packages.linux_6_12.acpi_call)
- linuxKernel.packages.linux_hardened.acpi_call (linuxKernel.packages.linux_6_12_hardened.acpi_call)
- linuxPackages_latest.acpi_call (linuxKernel.packages.linux_6_17.acpi_call)
- linuxKernel.packages.linux_6_6.acpi_call
- linuxPackages_lqx.acpi_call (linuxKernel.packages.linux_lqx.acpi_call)
- linuxPackages_xanmod.acpi_call (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod_latest.acpi_call (linuxKernel.packages.linux_xanmod_latest.acpi_call, linuxPackages_xanmod_stable.acpi_call)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- lure-of-the-temptress
- microsoft-identity-broker
- monosat
- mozart2
- nemo-preview
- niff
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-tasks
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pinpoint
- pulseaudio-ctl
- quadrapassel
- ratman
- talkfilters
- themechanger
- xfce.xfdashboard

---

Error logs: `x86_64-linux`

python312Packages.monosat
<pre>
def addBinaryClause( S ,  lit1 ,  lit2 ):
    &quot;&quot;&quot;Cython signature: bint addBinaryClause(void* S, int lit1, int lit2)&quot;&quot;&quot;

    assert isinstance(lit1, (int, long)), &#x27;arg lit1 wrong type&#x27;
                                  ^
------------------------------------------------------------

monosat/monosat_p.pyx:174:34: undeclared name not builtin: long
Traceback (most recent call last):
  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s857kqbrwws54bcm5h4q80l4mgxmhh5k-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
  File &quot;/nix/store/s857kqbrwws54bcm5h4q80l4mgxmhh5k-python3.12-cython-3.1.4/lib/python3.12/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

python313Packages.monosat
<pre>  File &quot;/build/source/src/monosat/api/python/nix_run_setup&quot;, line 8, in &lt;module&gt;
    exec(compile(getattr(tokenize, &#x27;open&#x27;, open)(__file__).read().replace(&#x27;\\r\\n&#x27;, &#x27;\\n&#x27;), __file__, &#x27;exec&#x27;))
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;setup.py&quot;, line 91, in &lt;module&gt;
    ext_modules=cythonize([Extension(&quot;monosat.monosat_p&quot;, [package_dir + &quot;/monosat/monosat_p.pyx&quot;],
                ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     include_dirs=[&quot;.&quot;, package_dir, package_dir + &quot;/monosat&quot;, monosat_path],
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     libraries=[&quot;monosat&quot;],
                                     ^^^^^^^^^^^^^^^^^^^^^^
                                     language=&quot;c&quot;, extra_compile_args=[&quot;-DNDEBUG&quot;, &quot;-O3&quot;]
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                                     )], include_path=[package_dir, package_dir + &quot;/monosat&quot;], gdb_debug=True),
                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y72mmp3vzfskqdhg70jrhpb2dfz3g0ni-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1159, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/y72mmp3vzfskqdhg70jrhpb2dfz3g0ni-python3.13-cython-3.1.4/lib/python3.13/site-packages/Cython/Build/Dependencies.py&quot;, line 1303, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: ./monosat/monosat_p.pyx</pre>

EDIT: monosat currently also fails on hydra
