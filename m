From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bsol-grub2-theme: init at 1.0
Date: Sun, 28 Dec 2025 05:35:37 +0000
Message-ID: <474472.r3614531799@nixpkgs.nixlore.dev>
In-Reply-To: <474472@nixpkgs.nixlore.dev>
References: <474472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474472#pullrequestreview-3614531799
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for maintaining your first package. Unfortunately, I'm not entirely sure this fits with our [Package Guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) for notability.

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

This package might be a better fit for the NUR, as mentioned by [this](https://github.com/harishnkr/bsol/issues/8#issuecomment-3178133046) comment in the upstream repository. Given that you expect this to be used in NixOS, it's also important to note that our GRUB maintenance isn't in a particularly good state, and we generally try to move users towards `systemd-boot` if at all possible, with the hopes of eventually dropping GRUB entirely in favour of solutions like the one described in [RFC 0153](https://www.github.com/NixOS/rfcs/pull/154).

This is not necessarily a hard no, but do keep in mind that adding more things to the already struggling GRUB ecosystem in Nixpkgs may be counterproductive.

> Reviewer: is there a way to customize the installation instructions shown for this package on [search.nixos.org](https://search.nixos.org/)?

No, there is not. You can use `meta.longDescription` to add markdown-formatted instructions that will appear alongside the "installation instructions" tab.
