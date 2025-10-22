From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Wed, 22 Oct 2025 03:35:23 +0000
Message-ID: <454032.c3430363832@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#issuecomment-3430363832
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry about the rebases, merge conflict)

I think this is actually ready, I did want to check in about a couple of the packages I moved though. Was hoping to be able to migrate the whole thing here, but oh well.
- raysession
- pithos
- greg
- patchance
- petrifoo

I was a little unsure if these violated this paragraph about `by-name/`

> Note that callPackage definitions in all-packages.nix with custom arguments should not be removed. That is a backwards-incompatible change because it changes the .override interface. Such packages may still be moved to pkgs/by-name however, in order to avoid the slightly superficial choice of directory / category in which the default.nix file was placed, but please keep the definition in all-packages.nix using callPackage. See also [changing implicit attribute defaults](https://github.com/NixOS/nixpkgs/blob/0a96514417855327087bb611f9ad7d2e7e89534c/pkgs/by-name/README.md#changing-implicit-attribute-defaults).

I can adjust those ones more if needed, but I had a hard time following that section
