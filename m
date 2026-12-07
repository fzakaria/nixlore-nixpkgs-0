From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Mon, 07 Dec 2026 08:52:47 +0000
Message-ID: <598096.c7476811021@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7476811021
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openssl list -all-algorithms` doesn't exist for libressl, making it hard to find this info. Thanks for digging up the release notes.
Re 4.3.x vs 4.4.x:
> LibreSSL stable branches are updated for 1 year after their corresponding OpenBSD branch is tagged for release

This means, with 4.3.0 releasing 2026-04-18, it will be supported until roughly 2027-04-18. This is *less* than our 26.11 release will have support for (end of june) and `libressl_4_3` should thus have been removed ahead of branch-off for nixos 26.11. For the nixpkgs purposes, this means while it is technically supported for now, it may as well not be, because it shouldn't even have been in stable.
