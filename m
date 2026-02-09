From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.python-magnumclient
Date: Mon, 09 Feb 2026 18:33:02 +0000
Message-ID: <488802.c3873285559@nixpkgs.nixlore.dev>
In-Reply-To: <488802@nixpkgs.nixlore.dev>
References: <488802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488802#issuecomment-3873285559
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has something to do with 3d959a7868b0ccf6176985e28cdaef9be62f7ba5 (https://github.com/NixOS/nixpkgs/pull/486641).

The build command used for nix packages does not works well with how sub-packages are defined on OpenStack when building from sources.

I can reproduce the build failure.

I have a an idea on how to fix it.
