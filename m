From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add uki support
Date: Fri, 19 Dec 2025 19:23:30 +0000
Message-ID: <471408.c3676260279@nixpkgs.nixlore.dev>
In-Reply-To: <471408@nixpkgs.nixlore.dev>
References: <471408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471408#issuecomment-3676260279
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UKIs are quite large on my system (~76.4 MB) causing UKI generation to fail after ~43 generations on my 4 GB boot partition.
Reducing maxGenerations to 10 yields a kernels directory size of ~750 MB, which is still quite large for 10 generations.

We should probably warn about storage usage.
