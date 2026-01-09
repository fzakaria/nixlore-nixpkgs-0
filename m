From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: Backup plugin (built-in) uses non Nix version of 7za
Date: Fri, 09 Jan 2026 09:56:11 +0000
Message-ID: <477491.c3728174416@nixpkgs.nixlore.dev>
In-Reply-To: <477491@nixpkgs.nixlore.dev>
References: <477491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477491#issuecomment-3728174416
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't repro on nixos-unstable, maybe https://github.com/NixOS/nixpkgs/commit/c37b9e8965a151d50ecf093a02787b3f93277867 fixed it? The file in `.config/.../7za` still fails with the dynamic linker error, but creating a backup works.
