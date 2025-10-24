From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy{_1}: remove blas dependencies on darwin
Date: Fri, 24 Oct 2025 13:43:37 +0000
Message-ID: <455045.c3443234513@nixpkgs.nixlore.dev>
In-Reply-To: <455045@nixpkgs.nixlore.dev>
References: <455045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455045#issuecomment-3443234513
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://conda-forge.org/news/2025/07/31/new-accelerate-macos/

My point: we can provide new blasProvider to blas using accelerate that eval blas=null on darwin. (like libGL), add extra hydra jobs that use accelerate as the blasProvider/lapackProvider. However, the default should be kept openblas for stability/compatibility.
