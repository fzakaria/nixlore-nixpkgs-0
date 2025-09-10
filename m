From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: Install 'bootStage2' as 'init' in all non-initrd configs
Date: Wed, 10 Sep 2025 14:44:46 +0000
Message-ID: <441777.c3275310767@nixpkgs.nixlore.dev>
In-Reply-To: <441777@nixpkgs.nixlore.dev>
References: <441777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441777#issuecomment-3275310767
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been slowly working on a complete refactor of those tests, and plan to drop testing of non-systemd init in that process. We can also use the Incus images for changing the default any time you want.
