From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.12.4 -> 3.13.1
Date: Wed, 08 Jul 2026 08:31:48 +0000
Message-ID: <518799.c4912889871@nixpkgs.nixlore.dev>
In-Reply-To: <518799@nixpkgs.nixlore.dev>
References: <518799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518799#issuecomment-4912889871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In there this does fix `gdal` build for me, at least.  `gdalMinimal` fails with
```
FAILED gdrivers/zarr_driver.py::test_zarr_read_simple_sharding - AssertionError: assert None is not None

= 1 failed, 18680 passed, 3720 skipped, 46 deselected, 5 xfailed, 4 warnings in 310.64s (0:05:10) =
```
(I only tested x86_64-linux now)
