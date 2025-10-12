From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libultrahdr: init at 1.4.0
Date: Sun, 12 Oct 2025 13:50:50 +0000
Message-ID: <451276.c3394456922@nixpkgs.nixlore.dev>
In-Reply-To: <451276@nixpkgs.nixlore.dev>
References: <451276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451276#issuecomment-3394456922
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `openusd`/`opengamepadui`: OOM error, caused by concurrent job.

For `x86_64-linux`:

- `meshlab`/`meshlab-unstable`/`python3Packages.pymeshlab`: Dependency `corto` built failed with CMake4: https://hydra.nixos.org/build/310043227
- `olive-editor`: This package use patched version of openimageio, which has been broken by CMake4

For `aarch64-drawin`:

- `colmap`: Dependency `flann` build failed with CMake4: https://hydra.nixos.org/build/308976048
- `f3d`/`python312Packages.f3d`: Dependency `assimp` built failed, see https://github.com/NixOS/nixpkgs/pull/449045
- `meshlab`/`meshlab-unstable`: Dependency `corto` built failed with CMake4: https://hydra.nixos.org/build/308967982
- `embree`: Dependency failed, see https://hydra.nixos.org/build/308973552
