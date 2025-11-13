From: "qsevers23" <qsevers23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] dotnet: 10.0.0-rc.2.25502.107 -> 10.0.0, 9.0.10 -> 9.0.11, 8.0.21 -> 8.0.22
Date: Thu, 13 Nov 2025 13:15:14 +0000
Message-ID: <461120.c3527771112@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120#issuecomment-3527771112
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait a minute, did you try to manually update all the files? We have an update script for that: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/dotnet/update.sh

`pkgs/development/compilers/dotnet/update.sh` only updated a few things, was trying to track down the changes/steps needed to grab the rest of the updates (release-info.json, deps.json). I'm assuming this is what @corngood is referring to. I can close this one out if it's duplicating efforts elsewhere. When I ran the script only the `x.0.nix` files updated automatically.
