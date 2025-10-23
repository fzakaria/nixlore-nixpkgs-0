From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netcdf-mpi: enable pnetcdf
Date: Thu, 23 Oct 2025 05:59:51 +0000
Message-ID: <454715.c3435283737@nixpkgs.nixlore.dev>
In-Reply-To: <454715@nixpkgs.nixlore.dev>
References: <454715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454715#issuecomment-3435283737
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, ${pnetcdf}/bin/pnetcdf-config has ref to openmpi^dev, which again make netcdf-mpi's closure large.
I will try to split pnetcdf outputs (need some patch)
