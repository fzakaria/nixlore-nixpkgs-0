From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Wed, 25 Feb 2026 09:49:49 +0000
Message-ID: <493943.c3958064454@nixpkgs.nixlore.dev>
In-Reply-To: <493943@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#issuecomment-3958064454
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build it locally on my `aarch64-darwin` as well

```
$ nix-build -A yt-dlp
this derivation will be built:
  /nix/store/as8sx74hnf7wnn135dpkhg1f0j65ihq2-yt-dlp-2026.02.21.drv
these 38 paths will be fetched (49.00 MiB download, 200.77 MiB unpacked):
  /nix/store/dszivafzpmszkc4a23dgz9r9znrcag2b-ICU-76104.4
  /nix/store/yjhmam4y0zqb36pzf3ldmwlgd6zdwxs7-atomicparsley-20240608.083822.1ed9031
  /nix/store/ja5h2fj5j7bdq680j7dqm7nvaxdlxw8a-curl-impersonate-1.4.3
  /nix/store/cyz295zqxf5k309zrrp2ks26x4vi8h7b-deno-2.6.10
  /nix/store/mk513qn0hw25jgj2803s84iplap1fwfs-ensure-newer-sources-hook
  /nix/store/k0dr67xbzni5c5mjnkgnd14hdvwcy0f3-ffmpeg-headless-8.0.1-bin
  /nix/store/s30ac1v7d923qh49ks3cvj8l977f9f1s-install-shell-files
  /nix/store/p1k4v9h7l9qqajnva4f3y00xcy8sr7p4-make-shell-wrapper-hook
  /nix/store/qwrll8ywm7ykxa4j47rcm12zjx1y5b8y-pypa-build-hook.sh
  /nix/store/ykqsp02yp2znadd1j8d0q0cc7g03ykm6-pypa-install-hook
  /nix/store/qvcxvpp4qk91f5zrmnyzs0vlmcjfh9jv-python-catch-conflicts-hook
  /nix/store/d2gy69jzwvwc543lv8g3k3birbif9q47-python-imports-check-hook.sh
  /nix/store/hdrp72pynr7mxdicys55phfz1cd3x217-python-namespaces-hook.sh
  /nix/store/sgxrx6lar7ld0syrzfd0a0srfrm13afj-python-output-dist-hook
  /nix/store/3w5jql4jvmx0625w3isiw61hrirl699q-python-relax-deps-hook
  /nix/store/pm2zqqqvawkbl8kkr3ik8wlwpz2ar465-python-remove-bin-bytecode-hook
  /nix/store/p184bh062lnlnfvnjdl9x6yc6r7p4a5b-python-remove-tests-dir-hook
  /nix/store/sfss7k1nc6p8i6j4s7bi459b5b065kp6-python-runtime-deps-check-hook.sh
  /nix/store/y2fkjr475vlfc8pr58rgngn1flj2b253-python3.13-brotli-1.2.0
  /nix/store/lc89q7qh5n4g8c1h9hjfvc6n0b4ph5mq-python3.13-build-1.4.0
  /nix/store/625vm7h521jsc4gi0dnk4k3imradc3rz-python3.13-cffi-2.0.0
  /nix/store/h161nmy05rmlq6cclymvndk11z2xvfwv-python3.13-curl-cffi-0.14.0
  /nix/store/ly4972c5vj0i5f8qm0hl8czvafr28m5z-python3.13-editables-0.5
  /nix/store/70z61hgchjii0fn0ficr4xhdmnfq2hv7-python3.13-hatchling-1.28.0
  /nix/store/fv7bp41bxr1rpvwf2rncb17xbb6q1kif-python3.13-installer-0.7.0
  /nix/store/fryazj8nrz2afh7wvf0wysngw7w61y1g-python3.13-mutagen-1.47.0
  /nix/store/i87liwmv6r456d9fr8vc7j42jc6bca2m-python3.13-pathspec-0.12.1
  /nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0
  /nix/store/734lb4wxnxjwrz8pygqf6ldrxf8qv47x-python3.13-pycparser-3.00
  /nix/store/mgqb6g4qhzsgh3yljb1fn1abyvilin3b-python3.13-pycryptodomex-3.23.0
  /nix/store/75ygyv5mikprj8f2xw1i2497k6wn96r9-python3.13-pyproject-hooks-1.2.0
  /nix/store/xx05a9lrksry0dmb4jzfrs6iq52av7zj-python3.13-trove-classifiers-2026.1.14.14
  /nix/store/2q0nl50kkx22ghh7djs25zvyn09vlpz5-python3.13-websockets-16.0
  /nix/store/syh49ns3bcsnzjjmw1qj7s604wpx15wx-python3.13-wheel-0.46.1
  /nix/store/9lb4r77nr42f4izr9y7rxfq2sx2lnlqp-python3.13-yt-dlp-ejs-0.5.0
  /nix/store/ys84hwjgbhivk5xdccyrxpb6mx4n4xrg-rtmpdump-2.6
  /nix/store/8jwna2kwiy9fzmbs9as5k823dqcsgpdm-source
  /nix/store/hl8dzz3lg5cn88vsn83lipn4lmf48xvj-wrap-python-hook
copying path '/nix/store/s30ac1v7d923qh49ks3cvj8l977f9f1s-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/sgxrx6lar7ld0syrzfd0a0srfrm13afj-python-output-dist-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/pm2zqqqvawkbl8kkr3ik8wlwpz2ar465-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/p184bh062lnlnfvnjdl9x6yc6r7p4a5b-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/8jwna2kwiy9fzmbs9as5k823dqcsgpdm-source' from 'https://cache.nixos.org'...
copying path '/nix/store/dszivafzpmszkc4a23dgz9r9znrcag2b-ICU-76104.4' from 'https://cache.nixos.org'...
copying path '/nix/store/yjhmam4y0zqb36pzf3ldmwlgd6zdwxs7-atomicparsley-20240608.083822.1ed9031' from 'https://cache.nixos.org'...
copying path '/nix/store/cyz295zqxf5k309zrrp2ks26x4vi8h7b-deno-2.6.10' from 'https://cache.nixos.org'...
copying path '/nix/store/mk513qn0hw25jgj2803s84iplap1fwfs-ensure-newer-sources-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qvcxvpp4qk91f5zrmnyzs0vlmcjfh9jv-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/hdrp72pynr7mxdicys55phfz1cd3x217-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/fryazj8nrz2afh7wvf0wysngw7w61y1g-python3.13-mutagen-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/y2fkjr475vlfc8pr58rgngn1flj2b253-python3.13-brotli-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sfss7k1nc6p8i6j4s7bi459b5b065kp6-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/d2gy69jzwvwc543lv8g3k3birbif9q47-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/k0dr67xbzni5c5mjnkgnd14hdvwcy0f3-ffmpeg-headless-8.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/p1k4v9h7l9qqajnva4f3y00xcy8sr7p4-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ly4972c5vj0i5f8qm0hl8czvafr28m5z-python3.13-editables-0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fv7bp41bxr1rpvwf2rncb17xbb6q1kif-python3.13-installer-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i87liwmv6r456d9fr8vc7j42jc6bca2m-python3.13-pathspec-0.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/734lb4wxnxjwrz8pygqf6ldrxf8qv47x-python3.13-pycparser-3.00' from 'https://cache.nixos.org'...
copying path '/nix/store/mgqb6g4qhzsgh3yljb1fn1abyvilin3b-python3.13-pycryptodomex-3.23.0' from 'https://cache.nixos.org'...
copying path '/nix/store/75ygyv5mikprj8f2xw1i2497k6wn96r9-python3.13-pyproject-hooks-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xx05a9lrksry0dmb4jzfrs6iq52av7zj-python3.13-trove-classifiers-2026.1.14.14' from 'https://cache.nixos.org'...
copying path '/nix/store/2q0nl50kkx22ghh7djs25zvyn09vlpz5-python3.13-websockets-16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/syh49ns3bcsnzjjmw1qj7s604wpx15wx-python3.13-wheel-0.46.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9lb4r77nr42f4izr9y7rxfq2sx2lnlqp-python3.13-yt-dlp-ejs-0.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ys84hwjgbhivk5xdccyrxpb6mx4n4xrg-rtmpdump-2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/lc89q7qh5n4g8c1h9hjfvc6n0b4ph5mq-python3.13-build-1.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hl8dzz3lg5cn88vsn83lipn4lmf48xvj-wrap-python-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/70z61hgchjii0fn0ficr4xhdmnfq2hv7-python3.13-hatchling-1.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3w5jql4jvmx0625w3isiw61hrirl699q-python-relax-deps-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/625vm7h521jsc4gi0dnk4k3imradc3rz-python3.13-cffi-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ykqsp02yp2znadd1j8d0q0cc7g03ykm6-pypa-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qwrll8ywm7ykxa4j47rcm12zjx1y5b8y-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/ja5h2fj5j7bdq680j7dqm7nvaxdlxw8a-curl-impersonate-1.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/h161nmy05rmlq6cclymvndk11z2xvfwv-python3.13-curl-cffi-0.14.0' from 'https://cache.nixos.org'...
building '/nix/store/as8sx74hnf7wnn135dpkhg1f0j65ihq2-yt-dlp-2026.02.21.drv'...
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
Running phase: unpackPhase
unpacking source archive /nix/store/8jwna2kwiy9fzmbs9as5k823dqcsgpdm-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/yt_dlp/webvtt.py"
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
Successfully built yt_dlp-2026.2.21-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-2242-254598248/source/dist /nix/var/nix/builds/nix-2242-254598248/source
Unpacking to: unpacked/yt_dlp-2026.2.21...OK
Repacking wheel as ./yt_dlp-2026.2.21-py3-none-any.whl...OK
/nix/var/nix/builds/nix-2242-254598248/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yt_dlp-2026.2.21-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed yt_dlp-2026.2.21-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-2242-254598248/ in /nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21...
gzipping man pages under /nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21/share/man/
patching script interpreter paths in /nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21
stripping (with command strip and flags -S) in  /nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21/lib /nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21/bin
checking for references to /nix/var/nix/builds/nix-2242-254598248/ in /nix/store/8hnwmpnd3f41nn139bzym3s3y2k6ws2s-yt-dlp-2026.02.21-dist...
patching script interpreter paths in /nix/store/8hnwmpnd3f41nn139bzym3s3y2k6ws2s-yt-dlp-2026.02.21-dist
Rewriting #!/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3.13 to #!/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12
wrapping `/nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21/bin/yt-dlp'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/503bhhddp97nhsygr97mjhs4vpdjjdhz-yt-dlp-2026.02.21
```
