From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libad9361: fix CMake 4 compatibility
Date: Thu, 09 Oct 2025 14:30:59 +0000
Message-ID: <450322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450322
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch to update cmake_minimum_required from 2.8.12 to 3.10.

CMake 4 doesn't support versions older than 3.5, and versions between 3.5-3.10 are deprecated.

Upstream PR: https://github.com/analogdevicesinc/libad9361-iio/pull/134

Fixes: #450318

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450322
base-commit: 72db901edda89d3ab677e76ef2bcb32dddf8fb3c
