From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.websockify
Date: Thu, 22 Oct 2026 12:27:18 +0000
Message-ID: <577350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577350
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix build "github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe#python3Packages.websockify"`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349760275

### Relevant log output
```console
structuredAttrs is enabled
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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zn0czdg3svv0zaafk5ayykapxlnz38sq-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/websockify/websockifyserver.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
running egg_info
creating websockify.egg-info
writing websockify.egg-info/PKG-INFO
writing dependency_links to websockify.egg-info/dependency_links.txt
writing entry points to websockify.egg-info/entry_points.txt
writing requirements to websockify.egg-info/requires.txt
writing top-level names to websockify.egg-info/top_level.txt
writing manifest file 'websockify.egg-info/SOURCES.txt'
reading manifest file 'websockify.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'websockify.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/websockify
copying websockify/websocketproxy.py -> build/lib/websockify
copying websockify/sysloghandler.py -> build/lib/websockify
copying websockify/websocket.py -> build/lib/websockify
copying websockify/auth_plugins.py -> build/lib/websockify
copying websockify/__main__.py -> build/lib/websockify
copying websockify/token_plugins.py -> build/lib/websockify
copying websockify/websocketserver.py -> build/lib/websockify
copying websockify/__init__.py -> build/lib/websockify
copying websockify/websockifyserver.py -> build/lib/websockify
running egg_info
writing websockify.egg-info/PKG-INFO
writing dependency_links to websockify.egg-info/dependency_links.txt
writing entry points to websockify.egg-info/entry_points.txt
writing requirements to websockify.egg-info/requires.txt
writing top-level names to websockify.egg-info/top_level.txt
reading manifest file 'websockify.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'websockify.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/websockify
copying build/lib/websockify/websocketproxy.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/sysloghandler.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/websocket.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/auth_plugins.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/__main__.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/token_plugins.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/websocketserver.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/__init__.py -> build/bdist.linux-x86_64/wheel/./websockify
copying build/lib/websockify/websockifyserver.py -> build/bdist.linux-x86_64/wheel/./websockify
running install_egg_info
Copying websockify.egg-info to build/bdist.linux-x86_64/wheel/./websockify-0.13.0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/websockify-0.13.0.dist-info/WHEEL
creating '/build/source/dist/.tmp-wgbd3la2/websockify-0.13.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'websockify/__init__.py'
adding 'websockify/__main__.py'
adding 'websockify/auth_plugins.py'
adding 'websockify/sysloghandler.py'
adding 'websockify/token_plugins.py'
adding 'websockify/websocket.py'
adding 'websockify/websocketproxy.py'
adding 'websockify/websocketserver.py'
adding 'websockify/websockifyserver.py'
adding 'websockify-0.13.0.dist-info/licenses/COPYING'
adding 'websockify-0.13.0.dist-info/METADATA'
adding 'websockify-0.13.0.dist-info/WHEEL'
adding 'websockify-0.13.0.dist-info/entry_points.txt'
adding 'websockify-0.13.0.dist-info/top_level.txt'
adding 'websockify-0.13.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mwebsockify-0.13.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for websockify-0.13.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed websockify-0.13.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/5c17s14z5iwr51azs480h7yaf1jb03w6-python3.14-websockify-0.13.0-dist
checking for references to /build/ in /nix/store/5c17s14z5iwr51azs480h7yaf1jb03w6-python3.14-websockify-0.13.0-dist...
patching script interpreter paths in /nix/store/5c17s14z5iwr51azs480h7yaf1jb03w6-python3.14-websockify-0.13.0-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0
checking for references to /build/ in /nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0...
patching script interpreter paths in /nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0
stripping (with command strip and flags -S -p) in /nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0/lib /nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/wj58m8w6n7fdqdj7vwy3khbhd30jpm6x-python3.14-websockify-0.13.0/bin/websockify'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: websockify
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.8, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
[1mcollecting ... [0m[1m
collected 87 items                                                             [0m

tests/test_auth_plugins.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                          [  4%][0m
tests/test_token_plugins.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m         [ 45%][0m
tests/test_websocket.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                [ 65%][0m
tests/test_websocketproxy.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                       [ 71%][0m
tests/test_websocketserver.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                      [ 77%][0m
tests/test_websockifyserver.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                      [100%][0m

=================================== FAILURES ===================================
[31m[1m_______________ JWSTokenTestCase.test_symmetric_jws_token_plugin _______________[0m

self = <test_token_plugins.JWSTokenTestCase testMethod=test_symmetric_jws_token_plugin>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_symmetric_jws_token_plugin[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        plugin = JWTTokenApi([33m"[39;49;00m[33m./tests/fixtures/symmetric.key[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
    [90m[39;49;00m
        secret = [96mopen[39;49;00m([33m"[39;49;00m[33m./tests/fixtures/symmetric.key[39;49;00m[33m"[39;49;00m).read()[90m[39;49;00m
        key = jwk.JWK()[90m[39;49;00m
        key.import_key(kty=[33m"[39;49;00m[33moct[39;49;00m[33m"[39;49;00m,k=secret)[90m[39;49;00m
        jwt_token = jwt.JWT({[33m"[39;49;00m[33malg[39;49;00m[33m"[39;49;00m: [33m"[39;49;00m[33mHS256[39;49;00m[33m"[39;49;00m}, {[33m'[39;49;00m[33mhost[39;49;00m[33m'[39;49;00m: [33m"[39;49;00m[33mremote_host[39;49;00m[33m"[39;49;00m, [33m'[39;49;00m[33mport[39;49;00m[33m'[39;49;00m: [33m"[39;49;00m[33mremote_port[39;49;00m[33m"[39;49;00m})[90m[39;49;00m
>       jwt_token.make_signed_token(key)[90m[39;49;00m

[1m[31mtests/test_token_plugins.py[0m:161: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwt.py[0m:614: in make_signed_token
    [0mt.add_signature(key, protected=[96mself[39;49;00m.header)[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jws.py[0m:546: in add_signature
    [0msig = c.sign()[90m[39;49;00m
          ^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jws.py[0m:153: in sign
    [0msignature = [96mself[39;49;00m.engine.sign([96mself[39;49;00m.key, sigin)[90m[39;49;00m
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwa.py[0m:141: in sign
    [0mh = [96mself[39;49;00m._hmac_setup(skey, payload)[90m[39;49;00m
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <jwcrypto.jwa._HS256 object at 0x7fffe9542900>
key = b'\xb1\xe7+z\xdf\xecj\xe7\x1e'
payload = b'eyJhbGciOiJIUzI1NiJ9.eyJob3N0IjoicmVtb3RlX2hvc3QiLCJwb3J0IjoicmVtb3RlX3BvcnQifQ'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m_hmac_setup[39;49;00m([96mself[39;49;00m, key, payload):[90m[39;49;00m
        [90m# Ensure key size matches RFC 7518 requirements[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m default_enforce_hmac_key_length [95mand[39;49;00m _bitsize(key) < [96mself[39;49;00m.keysize:[90m[39;49;00m
>           [94mraise[39;49;00m InvalidJWEKeyLength([96mself[39;49;00m.keysize, _bitsize(key))[90m[39;49;00m
[1m[31mE           jwcrypto.common.InvalidJWEKeyLength: Expected key of length 256, got 72[0m

[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwa.py[0m:134: InvalidJWEKeyLength
[31m[1m_ JWSTokenTestCase.test_symmetric_jws_token_plugin_with_illigal_key_exception __[0m

self = <test_token_plugins.JWSTokenTestCase testMethod=test_symmetric_jws_token_plugin_with_illigal_key_exception>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_symmetric_jws_token_plugin_with_illigal_key_exception[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        plugin = JWTTokenApi([33m"[39;49;00m[33mwrong_sauce[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
    [90m[39;49;00m
        secret = [96mopen[39;49;00m([33m"[39;49;00m[33m./tests/fixtures/symmetric.key[39;49;00m[33m"[39;49;00m).read()[90m[39;49;00m
        key = jwk.JWK()[90m[39;49;00m
        key.import_key(kty=[33m"[39;49;00m[33moct[39;49;00m[33m"[39;49;00m,k=secret)[90m[39;49;00m
        jwt_token = jwt.JWT({[33m"[39;49;00m[33malg[39;49;00m[33m"[39;49;00m: [33m"[39;49;00m[33mHS256[39;49;00m[33m"[39;49;00m}, {[33m'[39;49;00m[33mhost[39;49;00m[33m'[39;49;00m: [33m"[39;49;00m[33mremote_host[39;49;00m[33m"[39;49;00m, [33m'[39;49;00m[33mport[39;49;00m[33m'[39;49;00m: [33m"[39;49;00m[33mremote_port[39;49;00m[33m"[39;49;00m})[90m[39;49;00m
>       jwt_token.make_signed_token(key)[90m[39;49;00m

[1m[31mtests/test_token_plugins.py[0m:176: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwt.py[0m:614: in make_signed_token
    [0mt.add_signature(key, protected=[96mself[39;49;00m.header)[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jws.py[0m:546: in add_signature
    [0msig = c.sign()[90m[39;49;00m
          ^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jws.py[0m:153: in sign
    [0msignature = [96mself[39;49;00m.engine.sign([96mself[39;49;00m.key, sigin)[90m[39;49;00m
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwa.py[0m:141: in sign
    [0mh = [96mself[39;49;00m._hmac_setup(skey, payload)[90m[39;49;00m
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <jwcrypto.jwa._HS256 object at 0x7fffe95647d0>
key = b'\xb1\xe7+z\xdf\xecj\xe7\x1e'
payload = b'eyJhbGciOiJIUzI1NiJ9.eyJob3N0IjoicmVtb3RlX2hvc3QiLCJwb3J0IjoicmVtb3RlX3BvcnQifQ'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m_hmac_setup[39;49;00m([96mself[39;49;00m, key, payload):[90m[39;49;00m
        [90m# Ensure key size matches RFC 7518 requirements[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m default_enforce_hmac_key_length [95mand[39;49;00m _bitsize(key) < [96mself[39;49;00m.keysize:[90m[39;49;00m
>           [94mraise[39;49;00m InvalidJWEKeyLength([96mself[39;49;00m.keysize, _bitsize(key))[90m[39;49;00m
[1m[31mE           jwcrypto.common.InvalidJWEKeyLength: Expected key of length 256, got 72[0m

[1m[31m/nix/store/9r08w6iv1jr5vpisz7xypla1x2y3218a-python3.14-jwcrypto-1.5.8/lib/python3.14/site-packages/jwcrypto/jwa.py[0m:134: InvalidJWEKeyLength
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/test_token_plugins.py::[1mJWSTokenTestCase::test_symmetric_jws_token_plugin[0m - jwcrypto.common.InvalidJWEKeyLength: Expected key of length 256, got 72
[31mFAILED[0m tests/test_token_plugins.py::[1mJWSTokenTestCase::test_symmetric_jws_token_plugin_with_illigal_key_exception[0m - jwcrypto.common.InvalidJWEKeyLength: Expected key of length 256, got 72
[31m========================= [31m[1m2 failed[0m, [32m85 passed[0m[31m in 9.80s[0m[31m =========================[0m
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-pre20261019-dev_b2b1e2c
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qyriad/.config/nix/nix.conf:/nix/store/44svp51x4f7ww2kalvz246hwdpzb4m3p-plasma-workspace-6.8.0/etc/xdg/nix/nix.conf:/nix/store/r350sw523jp2piypdqvwdhbfbh9wdzqc-kwin-6.8.0/etc/xdg/nix/nix.conf:/nix/store/sm1w8j1hg24zfbp12fmqy4bx1g1h91z9-baloo-6.30.0/etc/xdg/nix/nix.conf:/home/qyriad/.config/kdedefaults/nix/nix.conf:/home/qyriad/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qyriad/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qyriad/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qyriad/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4hfk33rgmqf1lj3cqnfbbk8ipp718gwz-lix-patched-2.97.0-dev-pre20261019-dev_b2b1e2c/share`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577350
