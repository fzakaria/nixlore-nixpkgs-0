From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sat, 22 Aug 2026 18:23:33 +0000
Message-ID: <481112.r5000778538@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#pullrequestreview-5000778538
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review on behalf of @NixOS/xen-project since we're about to merge this one:

I tested `pkgs.grub2_pvgrub_image` and `pkgs.grub2_pvhgrub_image` against this PR, both can boot a NixOS DomU in their corresponding guest type.
