From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/incus/virtual-machine: switch to repart image for more customization
Date: Thu, 10 Sep 2026 03:26:06 +0000
Message-ID: <560600.c5612181524@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600#issuecomment-5612181524
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built incus.tests and incus-lts.tests, which is overkill but covers the new image use on VMs.

This is probably good to go imo. I'm inclined to not update the release notes. This seems to be an implementation detail, and the qemu image is still available at this time.
