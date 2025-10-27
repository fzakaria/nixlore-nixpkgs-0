From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dask-awkward: mark as broken for dask > 2025.4.0
Date: Mon, 27 Oct 2025 11:27:15 +0000
Message-ID: <446595.c3450804749@nixpkgs.nixlore.dev>
In-Reply-To: <446595@nixpkgs.nixlore.dev>
References: <446595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446595#issuecomment-3450804749
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dask_awkward doesn't build on master

 Checking runtime dependencies for dask_awkward-2025.5.0-py3-none-any.whl
       >   - dask<2025.4.0,>=2023.04.0 not satisfied by version 2025.7.0
       For full logs, run:
         nix log /nix/store/jfgic5f2sk6m0696jnspwd2kcmbyww51-python3.13-dask-awkward-2025.5.0.drv
