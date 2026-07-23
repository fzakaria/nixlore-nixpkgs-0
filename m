From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: remove gtk2 support where it is off by default
Date: Thu, 23 Jul 2026 20:43:08 +0000
Message-ID: <544746.rc3641264351@nixpkgs.nixlore.dev>
In-Reply-To: <544746.rc3638443784@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev> <544746.rc3638443784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746#discussion_r3641264351
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix

personally i don't think it's super valuable, so i'd rather not. ime these types of things just tend to sit around forever without automation to get rid of them (which we do have for e.g. `aliases.nix`, but not for these override flags), and i strongly doubt this flag is in any sort of widespread use anyway.
