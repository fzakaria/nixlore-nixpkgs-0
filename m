From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Thu, 05 Feb 2026 20:28:47 +0000
Message-ID: <486359.c3856026037@nixpkgs.nixlore.dev>
In-Reply-To: <486359@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#issuecomment-3856026037
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated [swig: 4.3.1 -> 4.4.1](https://github.com/NixOS/nixpkgs/pull/486359/commits/cb9e212ad2b8a1c02df9fffc15cc1551907aab35) so that we can do [python3Packages.pythonocc-core: 7.8.1.1 -> 7.9.0-unstable-2025-12-31](https://github.com/NixOS/nixpkgs/pull/486359/commits/81f942763c0715682e276bb9986a120006c86eba) without any overrides.



upstream does not require exactly swig 4.4.1, current swig4.3.1 should be compatible. We don't have to risk upgrading swig. See https://github.com/tpaviot/pythonocc-core/blob/2f8f1a7d99312e8b3e81d0bb2adab9b1e717d37b/CMakeLists.txt#L113
