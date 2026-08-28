From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iagno: 3.38.1 -> 50.0
Date: Fri, 28 Aug 2026 13:14:43 +0000
Message-ID: <557101.rc3880867470@nixpkgs.nixlore.dev>
In-Reply-To: <557101.rc3879517236@nixpkgs.nixlore.dev>
References: <557101@nixpkgs.nixlore.dev> <557101.rc3879517236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557101#discussion_r3880867470
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix

Hmm, I guess that depends on how we want to define our packaging scope. It's currently still part of what's added to your system when `services.gnome.games.enable` is enabled, so I kept our `meta.teams` entry for now. I wonder if that list follows any upstream reference.
