From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydrus: 631 -> 643, add maintainer KunyaKud
Date: Sat, 18 Oct 2025 23:09:53 +0000
Message-ID: <453324.c3419050042@nixpkgs.nixlore.dev>
In-Reply-To: <453324@nixpkgs.nixlore.dev>
References: <453324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453324#issuecomment-3419050042
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need some help from @NixOS/darwin-maintainers please, anyone familiar why this is failing on aarch64-darwin?

```
python3.13-imageio> =========================== short test summary info ============================
python3.13-imageio> FAILED tests/test_ffmpeg.py::test_webcam_process_termination - psutil.NoSuchProcess: process no longer exists (pid=8304, name='ps')
python3.13-imageio> = 1 failed, 279 passed, 5 skipped, 17 deselected, 5 xfailed, 312 warnings in 111.26s (0:01:51) =
error: Cannot build '/nix/store/whmhgzabdbvv2znl28k4m2rwmdnfq7p0-python3.13-imageio-2.37.0.drv'.
       Reason: builder failed with exit code 1.
```
