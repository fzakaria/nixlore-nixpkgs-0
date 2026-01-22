From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: make build reproducible
Date: Thu, 22 Jan 2026 15:17:02 +0000
Message-ID: <482704.c3784958941@nixpkgs.nixlore.dev>
In-Reply-To: <482704@nixpkgs.nixlore.dev>
References: <482704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482704#issuecomment-3784958941
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note CMAKE_SYSTEM_NAME and CMAKE_HOST_SYSTEM_NAME is set when cross compiling, maybe we can set these variable when build locally.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/lib/cmake.nix#L13
