From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Wed, 30 Sep 2026 03:54:00 +0000
Message-ID: <568480.c5903712795@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#issuecomment-5903712795
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another small thing but what about patching out the gtk2 code in the install script? I'm thinking with all the variants being created in `buildPhase` it might just speed things up a tiny bit

[remove-gtk2.patch](https://github.com/user-attachments/files/32838570/remove-gtk2.patch)
