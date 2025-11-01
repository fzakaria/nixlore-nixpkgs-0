From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sat, 01 Nov 2025 17:38:42 +0000
Message-ID: <442841.c3476615905@nixpkgs.nixlore.dev>
In-Reply-To: <442841@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#issuecomment-3476615905
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442841`
Commit: [`3e5ebb749443ae929ffb72dbee481f98ed20fa44`](https://github.com/NixOS/nixpkgs/commit/3e5ebb749443ae929ffb72dbee481f98ed20fa44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e5ebb749443ae929ffb72dbee481f98ed20fa44..pull/442841/head))
Merge: [`e5d319ade21fa663c4bd96d0983cc0d77c125dc8`](https://github.com/NixOS/nixpkgs/commit/e5d319ade21fa663c4bd96d0983cc0d77c125dc8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19000179541

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 10 packages built:

- python312Packages.jpegiptc
- python312Packages.jpegiptc.dist
- python312Packages.thumbor-plugins-gifv
- python312Packages.thumbor-plugins-gifv.dist
- python313Packages.jpegiptc
- python313Packages.jpegiptc.dist
- python313Packages.thumbor-plugins-gifv
- python313Packages.thumbor-plugins-gifv.dist
- thumbor
- thumbor.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 10 packages built:

- python312Packages.jpegiptc
- python312Packages.jpegiptc.dist
- python312Packages.thumbor-plugins-gifv
- python312Packages.thumbor-plugins-gifv.dist
- python313Packages.jpegiptc
- python313Packages.jpegiptc.dist
- python313Packages.thumbor-plugins-gifv
- python313Packages.thumbor-plugins-gifv.dist
- thumbor
- thumbor.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- thumbor
- thumbor.dist

  :white_check_mark: 8 packages built:

- python312Packages.jpegiptc
- python312Packages.jpegiptc.dist
- python312Packages.thumbor-plugins-gifv
- python312Packages.thumbor-plugins-gifv.dist
- python313Packages.jpegiptc
- python313Packages.jpegiptc.dist
- python313Packages.thumbor-plugins-gifv
- python313Packages.thumbor-plugins-gifv.dist

---

Error logs: `x86_64-darwin`

thumbor
<pre>FAILED tests/test_point.py::FocalPointTestCase::test_aligned_point_center_middle - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_aligned_point_top_left - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_default_alignment_percentages - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_default_weight - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_from_dict - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_square_point - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_to_dict - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_weighted - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_extract_cover - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_fit_in - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detection_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detection_error_not_ignoring_it - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detectors - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_with_stretch - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_transform_meta_with_orientation - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_transform_with_flip - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_get_target_dimensions - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_invalid_crop - PermissionError: [Errno 1] Operation not permitted
= 441 failed, 154 passed, 9 skipped, 20 deselected, 2 xpassed, 13 warnings in 59.05s =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- thumbor
- thumbor.dist

  :white_check_mark: 8 packages built:

- python312Packages.jpegiptc
- python312Packages.jpegiptc.dist
- python312Packages.thumbor-plugins-gifv
- python312Packages.thumbor-plugins-gifv.dist
- python313Packages.jpegiptc
- python313Packages.jpegiptc.dist
- python313Packages.thumbor-plugins-gifv
- python313Packages.thumbor-plugins-gifv.dist

---

Error logs: `aarch64-darwin`

thumbor
<pre>FAILED tests/test_point.py::FocalPointTestCase::test_aligned_point_center_middle - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_aligned_point_top_left - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_default_alignment_percentages - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_default_weight - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_from_dict - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_square_point - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_to_dict - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_point.py::FocalPointTestCase::test_new_point_weighted - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_extract_cover - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_fit_in - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detection_error - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detection_error_not_ignoring_it - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_images_with_detectors - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_resize_with_stretch - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_transform_meta_with_orientation - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_can_transform_with_flip - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_get_target_dimensions - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_transformer.py::TransformerTestCase::test_invalid_crop - PermissionError: [Errno 1] Operation not permitted
= 441 failed, 154 passed, 9 skipped, 20 deselected, 2 xpassed, 13 warnings in 11.07s =</pre>
