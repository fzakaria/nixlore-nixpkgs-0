From: "qsevers23" <qsevers23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: november 2025 releases
Date: Thu, 13 Nov 2025 13:29:39 +0000
Message-ID: <461246.rc2523478306@nixpkgs.nixlore.dev>
In-Reply-To: <461246.patch.634c1552b48d@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev> <461246.patch.634c1552b48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246#discussion_r2523478306
X-GitHub-Login: qsevers23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix b/pkgs/development/compilers/dotnet/10/bootstrap-sdk.nix

Not sure if right or wrong here, but is there a reason why these are pulling in the `rc.2` versions instead of he fully released 10.0.0? https://www.nuget.org/packages/runtime.osx-x64.Microsoft.NETCore.ILDAsm/10.0.0
