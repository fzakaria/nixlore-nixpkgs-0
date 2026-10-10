From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: fix ROCm MPI install checks without a GPU
Date: Sat, 10 Oct 2026 07:12:53 +0000
Message-ID: <572343.c6095003639@nixpkgs.nixlore.dev>
In-Reply-To: <572343@nixpkgs.nixlore.dev>
References: <572343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572343#issuecomment-6095003639
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just disable doInstallCheck for mpi with rocm support.
