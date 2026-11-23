From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless,demo,space-age}{,-experimental}: migrate to by-name
Date: Mon, 23 Nov 2026 06:27:15 +0000
Message-ID: <581831.c7093349594@nixpkgs.nixlore.dev>
In-Reply-To: <581831@nixpkgs.nixlore.dev>
References: <581831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581831#issuecomment-7093349594
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heyho,

sorry if I came over rude the first time. I was on my phone at an airport and probably should have just waited until I am back.
I think the change is fine. But this motivation is weird to me.

> Mitigating Merge Conflicts: pkgs/top-level/all-packages.nix is one of the most heavily modified files in the entire repository. Moving these variants out of the global scope and into dedicated package.nix files under pkgs/by-name/fa/ completely eliminates git merge conflicts when any of the Factorio packages or neighboring packages are updated.

the all-packages file is never really touched when working with version updates...

in regards to the other 2 bulletpoints I would agree that this is a sensible change, especially if it potentially fixes a problem with r-ryantm
