From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: mpi: dependencies -> propagatedBuildInputs
Date: Mon, 03 Nov 2025 12:38:45 +0000
Message-ID: <456784.c3480324486@nixpkgs.nixlore.dev>
In-Reply-To: <456784@nixpkgs.nixlore.dev>
References: <456784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456784#issuecomment-3480324486
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approve markuskowa's advice to not use propagateBuildInputs for mpiexec, maybe we should switch to buildInputs. I will check this in another pr.
