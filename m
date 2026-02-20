From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblas: 1.8.1 -> 1.8.1-unstable-2025-11-08
Date: Fri, 20 Feb 2026 10:44:05 +0000
Message-ID: <492224.c3933009851@nixpkgs.nixlore.dev>
In-Reply-To: <492224@nixpkgs.nixlore.dev>
References: <492224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492224#issuecomment-3933009851
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vtk find boost component according to libLAS_VERSION. 
See also https://gitlab.kitware.com/vtk/vtk/-/blob/master/IO/LAS/CMakeLists.txt#L11-L20

For boost 1.89 compatible libLAS, we need a develop version of libLAS after 
https://github.com/libLAS/libLAS/pull/225
https://github.com/libLAS/libLAS/pull/221
https://github.com/libLAS/libLAS/commit/54c27adf400fe3a080c6a1be4b60a50e8b4bfe18
