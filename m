From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Sat, 24 Jan 2026 05:09:49 +0000
Message-ID: <479289.c3793833637@nixpkgs.nixlore.dev>
In-Reply-To: <479289@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#issuecomment-3793833637
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

The Master PDF Editor is an example that the `passthru.updateScript = writeShellScript` can directly run curl/gnused/gnugrep/coreutils
https://github.com/NixOS/nixpkgs/blob/8fe491e07cc8d6b2783f1208a8d9135e9ddf8580/pkgs/by-name/ma/masterpdfeditor/package.nix#L78

Bot PR: 
https://github.com/NixOS/nixpkgs/pull/444240

I figure out that R. RyanTM nixpkgs-update bot is host on https://github.com/nix-community/infra/tree/master/hosts/build02
nixpkgs-update-worker has included these nixpkgsUpdateSystemDependencies in PATH
https://github.com/nix-community/infra/blob/f91a8602dd49b0a8d57ad75b09dad33c4410543e/hosts/build02/nixpkgs-update.nix#L13
