From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pythonPackages.prefect: 3.7.0 -> 3.8.3
Date: Fri, 04 Sep 2026 14:20:00 +0000
Message-ID: <555344.c5541778300@nixpkgs.nixlore.dev>
In-Reply-To: <555344@nixpkgs.nixlore.dev>
References: <555344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555344#issuecomment-5541778300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build, e.g. https://hydra.nixos.org/build/343046097
> - fastapi<1.0.0,>=0.139.0 not satisfied by version 0.136.3
