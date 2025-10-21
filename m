From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: fix build with cmake4
Date: Tue, 21 Oct 2025 09:12:08 +0000
Message-ID: <454134.c3425554996@nixpkgs.nixlore.dev>
In-Reply-To: <454134@nixpkgs.nixlore.dev>
References: <454134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454134#issuecomment-3425554996
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454134`
Commit: [`6c5f2d64d73e926d21b1a5daa7e74cab479145a0`](https://github.com/NixOS/nixpkgs/commit/6c5f2d64d73e926d21b1a5daa7e74cab479145a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c5f2d64d73e926d21b1a5daa7e74cab479145a0..pull/454134/head))
Merge: [`ebd8c5238bed7dafe502e0c42d768f1e634c4143`](https://github.com/NixOS/nixpkgs/commit/ebd8c5238bed7dafe502e0c42d768f1e634c4143)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18678635190

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ciftilib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ciftilib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ciftilib

---

Error logs: `x86_64-darwin`

ciftilib
<pre>	  3 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.dscalar.nii (Failed)
	  4 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.dscalar.nii (Failed)
	  5 - info-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  6 - rewrite-little-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  7 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  8 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  9 - info-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 10 - rewrite-little-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 11 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 12 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 13 - info-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 14 - rewrite-little-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 15 - rewrite-little-md5-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 16 - datatype-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 17 - info-ones.dscalar.nii (Failed)
	 18 - rewrite-little-ones.dscalar.nii (Failed)
	 19 - rewrite-little-md5-ones.dscalar.nii (Failed)
	 20 - datatype-ones.dscalar.nii (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ciftilib

---

Error logs: `aarch64-darwin`

ciftilib
<pre>	  3 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.dscalar.nii (Failed)
	  4 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.dscalar.nii (Failed)
	  5 - info-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  6 - rewrite-little-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  7 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  8 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.dtseries.nii (Failed)
	  9 - info-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 10 - rewrite-little-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 11 - rewrite-little-md5-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 12 - datatype-Conte69.MyelinAndCorrThickness.32k_fs_LR.ptseries.nii (Failed)
	 13 - info-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 14 - rewrite-little-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 15 - rewrite-little-md5-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 16 - datatype-Conte69.parcellations_VGD11b.32k_fs_LR.dlabel.nii (Failed)
	 17 - info-ones.dscalar.nii (Failed)
	 18 - rewrite-little-ones.dscalar.nii (Failed)
	 19 - rewrite-little-md5-ones.dscalar.nii (Failed)
	 20 - datatype-ones.dscalar.nii (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
