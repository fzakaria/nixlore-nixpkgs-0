From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnome: 50.3 -> 50.4
Date: Sun, 09 Aug 2026 15:53:51 +0000
Message-ID: <550562.r4891801705@nixpkgs.nixlore.dev>
In-Reply-To: <550562@nixpkgs.nixlore.dev>
References: <550562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550562#pullrequestreview-4891801705
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Tested basic functionality of GNOME in a VM :heavy_check_mark: 
- Packages:
  - gdm: changelog contains multiple security fixes - haven't tried exploiting one of them to see if they are fixed but I did stress-test GDM with multiple users, switching, etc. :heavy_check_mark: 
  - gexiv2: contains just a bugfix, checked photo metadata in Files :heavy_check_mark: 
  - gnome-control-center, gnome-initial-setup: just translation updates :heavy_check_mark: 
  - gnome-maps: tested basic functionality :heavy_check_mark: 
  - gnome-shell: bugfixes, did some basic tests :heavy_check_mark: 
  - gnome-user-docs: tested basic functionality :heavy_check_mark: 
  - gvfs: bugfixes & small security fixes, did not test :heavy_check_mark: 
  - libshumate: single bugfix, I asume it's used in Maps, tested basic functionality there :heavy_check_mark: 
  - mutter: bugfixes, did some basic tests in the shell :heavy_check_mark:

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
