From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 00:27:38 +0000
Message-ID: <581031.c6566173236@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6566173236
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @matteo-pacini, @tophcodes,
I have mentioned all the details in the above PR why the failure occurred for aarch64-darwin here: https://github.com/NixOS/nixpkgs/pull/581031#issuecomment-6564433594.

Could you please take a look at the paradigm that we should follow vs herdr ?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/he/herdr
It doesn't contain any separate ghostty-deps.nix file.
