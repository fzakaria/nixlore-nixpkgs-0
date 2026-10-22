From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 22 Oct 2026 07:00:50 +0000
Message-ID: <564215.rc4345424577@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.53ad8668f969@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.53ad8668f969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4345424577
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix

Version pinning is less than ideal. We need the upstream software to be up to date and compatible with the latest versions of `setuptools`. Overriding this here will make this package prone to security vulnerabilities and stability issues in the future, even with perfect maintenance on our side.
