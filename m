From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iagno: 3.38.1 -> 50.0
Date: Fri, 28 Aug 2026 09:32:18 +0000
Message-ID: <557101.rc3879517236@nixpkgs.nixlore.dev>
In-Reply-To: <557101.patch.bdd43d1b0e82@nixpkgs.nixlore.dev>
References: <557101@nixpkgs.nixlore.dev> <557101.patch.bdd43d1b0e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557101#discussion_r3879517236
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix

Since the app isn't part of GNOME Core (anymore), we should consider removing the team from it. It would be unmaintained then, so I'm also not super opposed to just leave the team there if maintenance is straight-forward, it's relatively easy to test changes anyway.
