From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: november 2025 releases
Date: Thu, 13 Nov 2025 13:50:18 +0000
Message-ID: <461246.rc2523548081@nixpkgs.nixlore.dev>
In-Reply-To: <461246.rc2523478306@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev> <461246.rc2523478306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246#discussion_r2523548081
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix

It's bootstrapping the build of the latest sdk using the previous sdk. Makes sense to me, because the new version doesn't exist at that point.
