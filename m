From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell-plugin-dns: init at 4.0.14
Date: Sun, 09 Aug 2026 16:59:23 +0000
Message-ID: <524991.c5232672747@nixpkgs.nixlore.dev>
In-Reply-To: <524991@nixpkgs.nixlore.dev>
References: <524991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524991#issuecomment-5232672747
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise.  I missed to add the package to `pkgs/by-name/nu/nushell/plugins/default.nix`, because I assumed `nushellPlugins = recurseIntoAttrs (callPackage ../by-name/nu/nushell/plugins { });` (in `pkgs/top-level/all-packages.nix`) would automatically recurse into subdirectories.
