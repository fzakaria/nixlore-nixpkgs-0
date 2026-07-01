From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm due to missing `torch==2.6.0`
Date: Wed, 01 Jul 2026 18:05:51 +0000
Message-ID: <436825.c4858739435@nixpkgs.nixlore.dev>
In-Reply-To: <436825@nixpkgs.nixlore.dev>
References: <436825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436825#issuecomment-4858739435
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
      Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1ji4wgaxa11gms2659i5pdcg9njc54aj-python3.13-prometheus-fastapi-instrumentator-7.1.0-dist
         /nix/store/wbwvkyfzhxmxzc0iyy283x0wk50j5lvv-python3.13-prometheus-fastapi-instrumentator-7.1.0
       Last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/6hbwxdr32paq1ixwwq4krn69dia7f4b0-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_middleware.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built prometheus_fastapi_instrumentator-7.1.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for prometheus_fastapi_instrumentator-7.1.0-py3-none-any.whl
       >   - starlette<1.0.0,>=0.30.0 not satisfied by version 1.1.0
       For full logs, run:
         nix log /nix/store/3a84jx6hg0yxj69yxh7iqy5sacvi268h-python3.13-prometheus-fastapi-instrumentator-7.1.0.drv
error: Cannot build '/nix/store/6m2yjk6nz390lk1yzilh8pmlyyfb1m13-python3.13-vllm-0.16.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n36glfgvvms09vc1abvhhlhixp8333c4-python3.13-vllm-0.16.0-dist
         /nix/store/pipfkn37cwwm9qqpr852zbw13i879xn6-python3.13-vllm-0.16.0
error: Build failed due to failed dependency
[I] maikel@i710700 ~/c/n/llms (main) [1]> sudo nix-channel --update
this derivation will be built:
  /nix/store/rhsbp9pcm4ji0n9l9glz8jjdv7yyn208-home-manager-26.05.tar.gz.drv
building '/nix/store/rhsbp9pcm4ji0n9l9glz8jjdv7yyn208-home-manager-26.05.tar.gz.drv'...
unpacking 3 channels...
```
