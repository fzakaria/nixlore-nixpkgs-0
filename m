From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.9.3 -> 2.10.2
Date: Wed, 15 Jul 2026 11:18:38 +0000
Message-ID: <541146.c4979937367@nixpkgs.nixlore.dev>
In-Reply-To: <541146@nixpkgs.nixlore.dev>
References: <541146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541146#issuecomment-4979937367
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cancel@nixos ~ [1]> nix build github:io12/nixpkgs/fix-build-pdal#pdal
error: Cannot build '/nix/store/pqz2w3nx2ki1w4f36ghlrlx4fphcxh1w-pdal-2.10.2.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/3zf8wk9zc2ar49x1shhr94zkr7lwhf6y-pdal-2.10.2
       Last 25 log lines:
       > 135/143 Test #145: pc2pc_test ..........................................   Passed    1.68 sec
       >         Start 146: chamfer_test
       > 136/143 Test #146: chamfer_test ........................................   Passed    1.12 sec
       >         Start 147: hausdorff_test
       > 137/143 Test #147: hausdorff_test ......................................   Passed    1.20 sec
       >         Start 148: random_test
       > 138/143 Test #148: random_test .........................................   Passed    0.50 sec
       >         Start 149: translate_test
       > 139/143 Test #149: translate_test ......................................   Passed    8.22 sec
       >         Start 150: pdal_io_ilvis2_metadata_test
       > 140/143 Test #150: pdal_io_ilvis2_metadata_test ........................   Passed    0.25 sec
       >         Start 151: pdal_io_ilvis2_reader_metadata_test
       > 141/143 Test #151: pdal_io_ilvis2_reader_metadata_test .................   Passed    0.27 sec
       >         Start 152: pdal_io_ilvis2_test
       > 142/143 Test #152: pdal_io_ilvis2_test .................................   Passed    0.29 sec
       >         Start 153: pdal_io_writer_test
       > 143/143 Test #153: pdal_io_writer_test .................................   Passed    0.26 sec
       >
       > 99% tests passed, 1 tests failed out of 143
       >
       > Total Test time (real) = 123.65 sec
       >
       > The following tests FAILED:
       >        124 - pdal_filters_randomize_test (Failed)
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/pqz2w3nx2ki1w4f36ghlrlx4fphcxh1w-pdal-2.10.2.drv
```
         
         
hello, i got this error. Only one error it seems?
