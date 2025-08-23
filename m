From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Sat, 23 Aug 2025 07:29:00 +0000
Message-ID: <432489.c3216531247@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3216531247
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Hi!
this time everything is good except this:
```
error: builder for '/nix/store/qspgjs6819p3is14pml9jsfx6p6c2cy8-python3.13-sphinxext-opengraph-0.12.0.drv' failed with exit code 1;
       last 25 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/4h5aai2691glibfvwfzsvkihs6900zyg-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/utils/convert_attestations.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.12.0
       > Including all tracked files automatically
       > setup.py build flags: ''
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
       >   File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/tokenize.py", line 455, in open
       >     buffer = _builtin_open(filename, 'rb')
       > FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
       For full logs, run:
         nix log /nix/store/qspgjs6819p3is14pml9jsfx6p6c2cy8-python3.13-sphinxext-opengraph-0.12.0.drv
error: 1 dependencies of derivation '/nix/store/ch4ns6ap1qd1wykdw1yv329v8nhd2dc7-kitty-0.42.2.drv' failed to build
```
