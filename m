From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsnip: update package name to `parsnip-cif`; parsnip-cif: fix build; parsnip-cif: add debtquity as maintainer; freud: update package name to `freud-analysis`; freud-analysis: fix build; freud-analysis: add debtquity as maintainer
Date: Wed, 28 Oct 2026 10:31:57 +0000
Message-ID: <579385.rc4399487839@nixpkgs.nixlore.dev>
In-Reply-To: <579385.patch.2bdf8970590d@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev> <579385.patch.2bdf8970590d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385#discussion_r4399487839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -497,7 +498,6 @@ mapAliases {
>    paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
>    paranoid-crypto = throw "'paranoid-crypto' has been removed because Google archived the unmaintained project."; # Added 2026-09-02
>    parselmouth = praat-parselmouth; # added 2026-07-26
> -  parsnip = parsnip-cif; # Added 2026-10-26

Why?
