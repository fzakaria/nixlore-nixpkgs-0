From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 26 Jun 2026 13:15:52 +0000
Message-ID: <532943.c4809924084@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4809924084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to backport to NixOS 26.05 or something, as the security starlette update broke it in there as well:
https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.python313Packages.mlflow-skinny.x86_64-linux
>   - starlette<1 not satisfied by version 1.1.0
