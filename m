From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Tue, 17 Feb 2026 20:21:06 +0000
Message-ID: <489368.rc2818904451@nixpkgs.nixlore.dev>
In-Reply-To: <489368.patch.c7beca362be4@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev> <489368.patch.c7beca362be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#discussion_r2818904451
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgx-ssl/package.nix b/pkgs/by-name/sg/sgx-ssl/package.nix
> @@ -1,95 +0,0 @@
> -{

All the removed packages need to be added to `pkgs/top-level/aliases.nix` with explanation.
