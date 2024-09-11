From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Wed, 11 Sep 2024 16:51:43 +0000
Message-ID: <341215.rc1755166226@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.df424faa4add@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.df424faa4add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1755166226
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-manager/package.nix b/pkgs/by-name/qu/qubes-manager/package.nix

The python files need a meta attribute set. Since a lot of the Qubes tools are GPLv2 and have the https://qubes-os.org homepage, we could deduplicate the meta attributes in a common file that is inherited and `//` updated as needed.
