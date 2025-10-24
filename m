From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageExifTool: 13.25 -> 13.39
Date: Fri, 24 Oct 2025 16:38:26 +0000
Message-ID: <455075.c3444033059@nixpkgs.nixlore.dev>
In-Reply-To: <455075@nixpkgs.nixlore.dev>
References: <455075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455075#issuecomment-3444033059
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building mat2 (on `x86_64-linux`) with the update #455074 still results in the following test failures:
```
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestGetMeta::test_webp - AssertionError: b'Warning: [minor] Improper EXIF header' not found in b'[-]...
FAILED tests/test_libmat2.py::TestGetMeta::test_webp - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
============ 3 failed, 121 passed, 70 warnings in 89.01s (0:01:29) =============
```
