From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.0.10.1 -> 3.1.6.2
Date: Sat, 11 Oct 2025 06:20:23 +0000
Message-ID: <449672.c3392970529@nixpkgs.nixlore.dev>
In-Reply-To: <449672@nixpkgs.nixlore.dev>
References: <449672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449672#issuecomment-3392970529
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `colmap` -> `flann` was no longer built with CMake4: https://hydra.nixos.org/build/308976048
- `meshlab` -> `corto` was no longer built with CMake4: https://hydra.nixos.org/build/308967982
- `f3d` -> `assimp`: see #449045
- `openusd` -> `pyside`: see #449160
- `embree`: Dependency failed, see https://hydra.nixos.org/build/308973552

---

If no more reports today, I will merge this PR
