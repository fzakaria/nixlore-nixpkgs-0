From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trilium-desktop (nixos-26.05)
Date: Fri, 31 Jul 2026 16:17:39 +0000
Message-ID: <546491.c5145048011@nixpkgs.nixlore.dev>
In-Reply-To: <546491@nixpkgs.nixlore.dev>
References: <546491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546491#issuecomment-5145048011
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating to a newer Trilium version is not really possible since there are breaking changes.

I don't see a point in keeping a version of Trilium around that does not even eval. While that technically fulfils the definition of "stable", it's also useless in practice.

I say just backport the breaking changes. Stable with working trilium-desktop that may be breaking for some users is strictly better than stable where it practically does not exist; thereby breaking *all* users.
