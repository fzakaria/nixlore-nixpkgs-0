From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Sun, 26 Jul 2026 18:57:33 +0000
Message-ID: <536963.rc3653195268@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3652158895@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3652158895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3653195268
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix

I agree this may not be stellar or complex coding. My angle with this (and potential future PR) is to add scientific tools that I use in my practice to nixpkgs. 

I find that nixpkgs great for general purpose software, but is still missing software that would be useful to make nix a platform to use for scientific computing, e.g. for handling imaging data, or here, for making nice plots. 

Of course, the one issue with many scientific projects is that they don't always have the long term structure and are not professionally maintained as other software. 

In the particular case of this software, the R version is already in, so I thought it would make sense to have the python version as well.
