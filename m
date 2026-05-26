From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: move hoogle docPackages into passthru
Date: Tue, 26 May 2026 16:24:31 +0000
Message-ID: <524444.c4546163986@nixpkgs.nixlore.dev>
In-Reply-To: <524444@nixpkgs.nixlore.dev>
References: <524444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524444#issuecomment-4546163986
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great — moving `docPackages` out of the top-level attrset so it's no longer exported as a build env var is the clean fix, and it keeps the buildCommand interpolation working unchanged. Thanks for the back-and-forth on this one 👍
