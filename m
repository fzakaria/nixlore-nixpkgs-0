From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] dotnet: 10.0.0-rc.2.25502.107 -> 10.0.0, 9.0.10 -> 9.0.11, 8.0.21 -> 8.0.22
Date: Thu, 13 Nov 2025 13:55:43 +0000
Message-ID: <461120.c3527939264@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120#issuecomment-3527939264
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qsevers23 if you're interested in doing this in the future, you could post on https://matrix.to/#/#dotnet:nixos.org when you start.

Essentially what I do is run `./maintainers/scripts/update.nix` for each of `dotnetCorePackages.sdk_{8..10}_0-bin` and `dotnetCorePackages.dotnet_{8..10}.vmr`.

However, since Microsoft can never do a release without changing something structurally in the process, or making a typo in the metadata, it usually involves some sort of fix to the update scripts.
