From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test disk timeout, kernel panic
Date: Wed, 06 May 2026 22:00:03 +0000
Message-ID: <514181.c4392509804@nixpkgs.nixlore.dev>
In-Reply-To: <514181@nixpkgs.nixlore.dev>
References: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181#issuecomment-4392509804
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, if I use [cachix/install-nix-action](https://github.com/cachix/install-nix-action/blob/master/install-nix.sh) on Git*Hub* actions (which AFAIK is also container-based), I can perform nixos tests just fine: https://github.com/dtomvan/puntbestanden/actions/runs/24625538344/job/72003762790#step:6:28594

And I don't think it's doing anything fancy, except maybe [this part](https://github.com/cachix/install-nix-action/blob/8aa03977d8d733052d78f4e008a241fd1dbf36b3/install-nix.sh#L10-L13) where it adds a (host) udev rule for kvm. Is KVM actually supported on gitlab.com's CI runners?

Slightly offtopic
Now that you mentioned it, my workflow only applying to GitHub and not GitLab is sadly yet another way I'm locked into github...
