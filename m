From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: petsc (rocm)
Date: Sat, 26 Sep 2026 04:31:58 +0000
Message-ID: <566900.c5843185391@nixpkgs.nixlore.dev>
In-Reply-To: <566900@nixpkgs.nixlore.dev>
References: <566900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566900#issuecomment-5843185391
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

petsc use diff test, not sure it is worth we expect the same output with rocm support.
can you try extra "export OMPI_MCA_accelerator="${OMPI_MCA_accelerator:-null}" in mpi-check-phase-hook.
