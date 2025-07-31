From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix cuda-aware mpi support
Date: Thu, 31 Jul 2025 09:03:22 +0000
Message-ID: <429641.c3139131087@nixpkgs.nixlore.dev>
In-Reply-To: <429641@nixpkgs.nixlore.dev>
References: <429641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429641#issuecomment-3139131087
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extra flags LD_LIBRARY_PATH=/run/opengl-driver/lib is needed to dlopen the nvidia cuda driver library at runtime, we need to figure out the exact library to be patchelfed with "--add-rpath /run/opengl-driver/lib"
