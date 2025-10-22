From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch-bin: 2.8.0 -> 2.9.0
Date: Wed, 22 Oct 2025 11:02:01 +0000
Message-ID: <452357.c3431812345@nixpkgs.nixlore.dev>
In-Reply-To: <452357@nixpkgs.nixlore.dev>
References: <452357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452357#issuecomment-3431812345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package currently fails to "build". It misses the `libnvshmem_host.so.3` library.
This will be addressed by https://github.com/NixOS/nixpkgs/pull/437723.
