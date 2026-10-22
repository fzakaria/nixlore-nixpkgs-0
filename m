From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 22 Oct 2026 13:12:37 +0000
Message-ID: <564215.rc4348738898@nixpkgs.nixlore.dev>
In-Reply-To: <564215.rc4345445833@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.rc4345445833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4348738898
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix

Good point, it was in the wrong place. 
I did not know about versionCheckHook, I've added the `  doInstallCheck = true;`, the version flag does not exist for the program so it failed.
