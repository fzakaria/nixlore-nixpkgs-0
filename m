From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zfs_2_4: init at 2.4.0
Date: Mon, 22 Dec 2025 13:33:26 +0000
Message-ID: <472150.c3682114201@nixpkgs.nixlore.dev>
In-Reply-To: <472150@nixpkgs.nixlore.dev>
References: <472150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472150#issuecomment-3682114201
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need it, but if you do need to install the user space tools manually for some reason, you should reference `config.zfs.package` in place of `pkgs.zfs` to ensure they always match what's configured for the system.
