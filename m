From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 03 Dec 2026 23:34:55 +0000
Message-ID: <596440.rc4793098673@nixpkgs.nixlore.dev>
In-Reply-To: <596440.r6180549005@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.r6180549005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4793098673
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichii/nx_tzdb.nix b/pkgs/by-name/li/lichii/nx_tzdb.nix

I can see that this package is already defined in `pkgs/by-name/ed/eden/nx_tzdb.nix` - my first instinct would also be to copy it over, but in this case it would be preferable to separate it into its own package at `pkgs/by-name/tz/tzdb_to_nx/package.nix`

just creating the parent directory and copying the file will be enough for it to be available everywhere

in the same commit please also remove the inline definition over in `eden`
