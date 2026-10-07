From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: switch from fetchurl to fetchFromGitHub
Date: Wed, 07 Oct 2026 10:20:33 +0000
Message-ID: <434723.c6035901221@nixpkgs.nixlore.dev>
In-Reply-To: <434723@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723#issuecomment-6035901221
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite get why the schlomi cmake module needs to be in the same pull
> request? Wouldn't it be much simpler to split that into it's own?

It was maintained in the same package because it is from the
same author and it only be used by this package in nixpkgs.
And currently, I think no others depends on shlomify-cmake-modules,
which is fine in the same PR for separation.
