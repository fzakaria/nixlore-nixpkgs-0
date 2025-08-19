From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nxt-python: modernize, fix build
Date: Tue, 19 Aug 2025 10:49:45 +0000
Message-ID: <434945.c3200239499@nixpkgs.nixlore.dev>
In-Reply-To: <434945@nixpkgs.nixlore.dev>
References: <434945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434945#issuecomment-3200239499
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, no error on my side. Well, I get a "no brick attached" error which makes sense. Neat snippet btw!

Build log
```
unpacking 'https://github.com/ryand56/nixpkgs/archive/fix/python/nxt-python.tar.gz' into the Git cache...
these 2 derivations will be built:
  /nix/store/26qgkfj6kq7x2gxg01j76yzyxab7jdc2-python3.13-nxt-python-3.5.1.drv
  /nix/store/2a3rzwr0mnmf4nlwd637armg66xky2pd-python3-3.13.5-env.drv
these 35 paths will be fetched (15.09 MiB download, 76.09 MiB unpacked):
  /nix/store/889cb1d1hvly3ccdjhsii6f4m5f884ph-dav1d-1.5.1
  /nix/store/vy0mz3qcqdycf9dxp7s06a1dizg7xwqi-freetype-2.13.3
  /nix/store/yjmpym3ksdbrkdcipjhm8gayhlv0jp4r-fribidi-1.0.16
  /nix/store/084l9gcppiyqwglglzvwbvxgk3k6cw1j-gdk-pixbuf-2.42.12
  /nix/store/3qzrn1zp5nrh41c5bkx7q5cnjx6l7qm8-giflib-5.2.2
  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3
  /nix/store/fz27xn16j1j3svm431vxbgxrl744s4q8-graphite2-1.3.14
  /nix/store/w46nrr5gly3vvsv2vmn5nfclznqngvc0-harfbuzz-11.2.1
  /nix/store/1cr7s1lydlhn7yhyc77rxqkmkss45clz-lcms2-2.17
  /nix/store/6qzjybdiqrwi2hhn1ffz0m8fv87jzf4d-lerc-4.0.0
  /nix/store/q18ggx06ds7shnb7rw0m2p2j2aznda24-libXau-1.0.12
  /nix/store/24kf4iz4g7gkh6mccjr4g616nalf67bk-libXdmcp-1.1.5
  /nix/store/kz3vmjbl164swlfw9n5gmzla5y9x4jhk-libaom-3.12.1
  /nix/store/zll6vav2b2kzc7h6353byw7s47qsghk1-libavif-1.3.0
  /nix/store/q1aig345yg8qkzb5y618xc14jr5rcs0x-libdeflate-1.24
  /nix/store/v32rmaw0c7cnqs52a64isqd149xwc1pc-libimagequant-4.3.4
  /nix/store/qcy4z04nv25sbiw9l2kixvahh4xlcbcs-libjpeg-turbo-3.1.1
  /nix/store/fvjkayjwp5ysfkmbvr4g5g4l8ba36wmy-libpng-apng-1.6.47
  /nix/store/s4jkdqx6nmckpmb5v0aqyk4mwhpgr3jw-libraqm-0.10.2
  /nix/store/34lr4lwh8wxk86zrbhw3c91cjcxfwd80-libselinux-3.8.1
  /nix/store/3p8970kqbbrjvn7a6l875vkp3sga3345-libtiff-4.7.0
  /nix/store/jmvlkzjg977fdv1zysp5y5lzjvxs2vdc-libusb-1.0.29
  /nix/store/137bc7m0vjdcc22wkdw655l67nm6wsng-libvmaf-3.0.0
  /nix/store/9yam7xvh7shxyljlqxgas6g1d334m040-libwebp-1.6.0
  /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0
  /nix/store/2m55mixr4fb8k7m50cagg3k3r3k7j34h-libyuv-1908
  /nix/store/flj34pm11pd3hp3cp7nkjgz7c2z1xnj0-openjpeg-2.5.2
  /nix/store/vxsnpwh4qp9n59fpw06w6j38qkvkv9bw-pytest-check-hook
  /nix/store/y7bzvqk5ilj7yi12li5mhcx0dzwa4qg1-python3.13-iniconfig-2.1.0
  /nix/store/52i8zy6a3k4msdpi4jnlg7q78pnaqh8w-python3.13-pillow-11.3.0
  /nix/store/bgd6cgm9qqdazia11grzzlavdwwfqfmr-python3.13-pluggy-1.6.0
  /nix/store/9hfmxmy977qmv6wbgplxnr0p8dgs4mvs-python3.13-poetry-core-2.1.3
  /nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5
  /nix/store/qv4hznlbnca3szb5qiy3z602c1dq2z42-python3.13-pyusb-1.3.1
  /nix/store/58qvzsmvprxiij8lcy9hy0qpj31pxwm6-source
copying path '/nix/store/889cb1d1hvly3ccdjhsii6f4m5f884ph-dav1d-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yjmpym3ksdbrkdcipjhm8gayhlv0jp4r-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/3qzrn1zp5nrh41c5bkx7q5cnjx6l7qm8-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1cr7s1lydlhn7yhyc77rxqkmkss45clz-lcms2-2.17' from 'https://cache.nixos.org'...
copying path '/nix/store/v32rmaw0c7cnqs52a64isqd149xwc1pc-libimagequant-4.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qcy4z04nv25sbiw9l2kixvahh4xlcbcs-libjpeg-turbo-3.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jmvlkzjg977fdv1zysp5y5lzjvxs2vdc-libusb-1.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/58qvzsmvprxiij8lcy9hy0qpj31pxwm6-source' from 'https://cache.nixos.org'...
copying path '/nix/store/6qzjybdiqrwi2hhn1ffz0m8fv87jzf4d-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q18ggx06ds7shnb7rw0m2p2j2aznda24-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/24kf4iz4g7gkh6mccjr4g616nalf67bk-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/q1aig345yg8qkzb5y618xc14jr5rcs0x-libdeflate-1.24' from 'https://cache.nixos.org'...
copying path '/nix/store/fvjkayjwp5ysfkmbvr4g5g4l8ba36wmy-libpng-apng-1.6.47' from 'https://cache.nixos.org'...
copying path '/nix/store/fz27xn16j1j3svm431vxbgxrl744s4q8-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/34lr4lwh8wxk86zrbhw3c91cjcxfwd80-libselinux-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/137bc7m0vjdcc22wkdw655l67nm6wsng-libvmaf-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y7bzvqk5ilj7yi12li5mhcx0dzwa4qg1-python3.13-iniconfig-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bgd6cgm9qqdazia11grzzlavdwwfqfmr-python3.13-pluggy-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9hfmxmy977qmv6wbgplxnr0p8dgs4mvs-python3.13-poetry-core-2.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qv4hznlbnca3szb5qiy3z602c1dq2z42-python3.13-pyusb-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vy0mz3qcqdycf9dxp7s06a1dizg7xwqi-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/irg9b8cr3rxqkmgvalddzh5ps6lxzva3-python3.13-pytest-8.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9yam7xvh7shxyljlqxgas6g1d334m040-libwebp-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2m55mixr4fb8k7m50cagg3k3r3k7j34h-libyuv-1908' from 'https://cache.nixos.org'...
copying path '/nix/store/kz3vmjbl164swlfw9n5gmzla5y9x4jhk-libaom-3.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3p8970kqbbrjvn7a6l875vkp3sga3345-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vxsnpwh4qp9n59fpw06w6j38qkvkv9bw-pytest-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/flj34pm11pd3hp3cp7nkjgz7c2z1xnj0-openjpeg-2.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/084l9gcppiyqwglglzvwbvxgk3k6cw1j-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/w46nrr5gly3vvsv2vmn5nfclznqngvc0-harfbuzz-11.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s4jkdqx6nmckpmb5v0aqyk4mwhpgr3jw-libraqm-0.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zll6vav2b2kzc7h6353byw7s47qsghk1-libavif-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/52i8zy6a3k4msdpi4jnlg7q78pnaqh8w-python3.13-pillow-11.3.0' from 'https://cache.nixos.org'...
building '/nix/store/26qgkfj6kq7x2gxg01j76yzyxab7jdc2-python3.13-nxt-python-3.5.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/58qvzsmvprxiij8lcy9hy0qpj31pxwm6-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nxt_python-3.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nxt_python-3.5.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed nxt_python-3.5.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1
checking for references to /build/ in /nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1...
patching script interpreter paths in /nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1
stripping (with command strip and flags -S -p) in  /nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/lib /nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/csx1byzbr7b4fail04w0y19sh5am0l2g-python3.13-nxt-python-3.5.1-dist
checking for references to /build/ in /nix/store/csx1byzbr7b4fail04w0y19sh5am0l2g-python3.13-nxt-python-3.5.1-dist...
patching script interpreter paths in /nix/store/csx1byzbr7b4fail04w0y19sh5am0l2g-python3.13-nxt-python-3.5.1-dist
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
wrapping `/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/nxt-test'...
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
wrapping `/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/nxt-server'...
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
wrapping `/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/nxt-screenshot'...
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
wrapping `/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/nxt-push'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nxt
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: setup.cfg
testpaths: nxt, tests
collected 176 items

nxt/locator.py ..                                                        [  1%]
tests/test_backend_bluetooth.py ........s                                [  6%]
tests/test_backend_devfile.py .....s                                     [  9%]
tests/test_backend_socket.py ..s                                         [ 11%]
tests/test_backend_usb.py .s                                             [ 12%]
tests/test_brick.py .................................................... [ 42%]
..................                                                       [ 52%]
tests/test_locator.py ...................                                [ 63%]
tests/test_motcont.py ...........                                        [ 69%]
tests/test_motor.py .............                                        [ 76%]
tests/test_sensors.py .........................................          [100%]

======================== 172 passed, 4 skipped in 0.99s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
building '/nix/store/2a3rzwr0mnmf4nlwd637armg66xky2pd-python3-3.13.5-env.drv'...
created 229 symlinks in user environment
/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env
```
```
$ ./result/bin/nxt-server
Finding brick...
Traceback (most recent call last):
  File "/nix/store/y9k0m4pkmh4vx7qzmi2kprqkj8pgqzi0-python3.13-nxt-python-3.5.1/bin/.nxt-server-wrapped", line 9, in <module>
    sys.exit(run())
             ~~~^^
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/command/server.py", line 73, in run
    with nxt.locator.find_with_options(options) as brick:
         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/locator.py", line 345, in find_with_options
    return find(find_all=False, **kwargs)
  File "/nix/store/g86pjigix7h0vc0dkrsm5bkwzrxfi9f2-python3-3.13.5-env/lib/python3.13/site-packages/nxt/locator.py", line 241, in find
    raise BrickNotFoundError("no brick found")
nxt.locator.BrickNotFoundError: no brick found
```
Same for `nxt-screenshot`.
