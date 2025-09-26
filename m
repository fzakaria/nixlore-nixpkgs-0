From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl2ps: fix build with cmake v4
Date: Fri, 26 Sep 2025 21:05:37 +0000
Message-ID: <446287.c3340521698@nixpkgs.nixlore.dev>
In-Reply-To: <446287@nixpkgs.nixlore.dev>
References: <446287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446287#issuecomment-3340521698
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems fine with me. I don't think anything is currently attempting to build it with cmake 4 though (`nativeBuildInputs` in `master` is showing `cmake-3.31.7`), so I can't really comment on that.

cmake v4 upgrade has been merged to staging-next, see https://github.com/NixOS/nixpkgs/pull/394444.
The purpose of this pr is to fix the dependency failure of vtk on staging-next branch.
