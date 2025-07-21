From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.7.0 -> 2.8.0
Date: Mon, 21 Jul 2025 09:14:26 +0000
Message-ID: <426328.c3095846554@nixpkgs.nixlore.dev>
In-Reply-To: <426328@nixpkgs.nixlore.dev>
References: <426328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426328#issuecomment-3095846554
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error occurs in fenics-dolfinx; we should fix fenics-dolfinx to ensure reproducible builds and tests.
fenics-basix builds successfully according to nixpkgs-review. I do not agree with limiting OMP_NUM_THREADS in this thread.

If you believe that limiting OMP_NUM_THREADS will improve testing efficiency, please open a separate PR to set OMP_NUM_THREADS in the pytest-xdist check hook.
