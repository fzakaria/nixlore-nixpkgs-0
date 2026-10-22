From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 22 Oct 2026 07:03:57 +0000
Message-ID: <564215.rc4345445833@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4345445833
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix

Given the simplicity of this test, perhaps a `versionCheckHook` is more appropriate? If anything this should really be in `installCheckPhase` instead of `checkPhase`.
