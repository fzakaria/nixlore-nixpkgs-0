From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lncur: init at 1.1.0
Date: Wed, 14 Jan 2026 23:35:35 +0000
Message-ID: <480152.r3663300536@nixpkgs.nixlore.dev>
In-Reply-To: <480152@nixpkgs.nixlore.dev>
References: <480152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480152#pullrequestreview-3663300536
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't the nix way to install cursors: they should be packaged in a derivation. You could still use your repo as src for the derivation, but only to use the resource files. Search nixpkgs filepaths for `cursors`, you'll find plenty of examples.

If you really want to distribute the package as it is for nixos, I would suggest adding a flake.nix to your project, exposing the package and maybe a dev shell.
