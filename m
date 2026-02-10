From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Tue, 10 Feb 2026 05:43:04 +0000
Message-ID: <433247.c3875460789@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3875460789
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took an initial stab at syncing cadquery-ocp and packaging 0.10.0. Some tests fail but weirdly they don't fail the build:

```
build123d> =========================== short test summary info ============================
build123d> FAILED tests/test_direct_api/test_face.py::TestFace::test_make_surface_patch - RuntimeError: Error building non-planar face with provided constraints
build123d> FAILED tests/test_direct_api/test_face.py::TestFace::test_make_surface_patch_error_checking - OCP.Standard.Standard_OutOfRange: NCollection_Sequence::ChangeValue
build123d> FAILED tests/test_persistence.py::TestPersistence::test_serialize_obj - TypeError: Read_s(): incompatible function arguments. The following argumen...
build123d> FAILED tests/test_persistence.py::TestPersistence::test_serialize_shape - TypeError: Read_s(): incompatible function arguments. The following argumen...
build123d> = 4 failed, 1318 passed, 1 skipped, 5 deselected, 5 xfailed, 2 xpassed, 4 warnings in 190.62s (0:03:10) =
build123d> Finished executing pytestCheckPhase
build123d> pytestCheckPhase completed in 3 minutes 12 seconds
```
