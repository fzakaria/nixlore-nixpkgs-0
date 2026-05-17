From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foonathan-lexy: init at 2025.05.0
Date: Sun, 17 May 2026 18:24:36 +0000
Message-ID: <521331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521331
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `foonathan-lexy`, a parser combinator library for C++17 and onwards by Jonathan Müller (https://github.com/foonathan/lexy).

Named `foonathan-lexy` to distinguish it from the existing `lexy` package (a Python CLI tool by a different author). This naming is consistent with the vcpkg registry: https://vcpkg.io/en/package/foonathan-lexy.

Tests are wired against the nixpkgs `doctest` package (replacing the upstream `FetchContent` download) and run as part of the build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521331
base-commit: 994cc24a83e1d17d38fd5c3095b4d47e22d91ad1
