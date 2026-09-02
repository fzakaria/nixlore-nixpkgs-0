From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 02 Sep 2026 13:27:21 +0000
Message-ID: <553786.c5510286851@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#issuecomment-5510286851
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/559140#pullrequestreview-5090163723, https://github.com/NixOS/nixpkgs/pull/559157#pullrequestreview-5090731416

This is shouldn't flag the kernel updates, I guess we need to exempt `pkgs/os-specific/linux/kernel/kernels-org.json`?
