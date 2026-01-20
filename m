From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wrapPython: use pkgsBuildTarget.makeWrapper by default
Date: Tue, 20 Jan 2026 12:50:46 +0000
Message-ID: <481907.c3772736123@nixpkgs.nixlore.dev>
In-Reply-To: <481907@nixpkgs.nixlore.dev>
References: <481907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481907#issuecomment-3772736123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A reproducer for the eval error:
> 
> ```shell
> nix build -Lf. --argstr system aarch64-darwin pkgsStatic.buildPackages.python3Packages.wrapPython --show-trace
> ```
> 
> Very peculiar why this happens only for Darwin...

Fixed. CC @emilazy as I see you edited the `apple-sdk` file and should be able to understand if I fixed it sensibly.
