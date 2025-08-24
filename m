From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: use qt6Packages
Date: Sun, 24 Aug 2025 01:42:28 +0000
Message-ID: <434552.c3217562988@nixpkgs.nixlore.dev>
In-Reply-To: <434552@nixpkgs.nixlore.dev>
References: <434552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434552#issuecomment-3217562988
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Qwt_include_dir do fix build failure on darwin platform, however, dependecy vtkWithQt6 failed with the  latest staging cycle been merged into master branch, thus nixpkgs-review failed. I will fix vtk build failure on darwin as soon as possible.
