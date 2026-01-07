From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Wed, 07 Jan 2026 14:43:24 +0000
Message-ID: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix 'std::iterator' deprecation warnings by defining iterator traits explicitly.
- Fix 'std::allocator::construct' removal in C++20 using std::allocator_traits.
- Resolve uninitialized variable warnings in dim2::Point.
- Add [[fallthrough]] attributes to intentional switch case transitions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477756
base-commit: e12e33eb58f53bb6db140412b49dde7b8c69f3bb
