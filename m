From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deprecate openzfs 2.3.5
Date: Fri, 30 Jan 2026 20:57:12 +0000
Message-ID: <484627.c3825697228@nixpkgs.nixlore.dev>
In-Reply-To: <484627@nixpkgs.nixlore.dev>
References: <484627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484627#issuecomment-3825697228
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Notify maintainers section is important to get this in front of the people who maintain individual packages. Please include that in the future.

We won't be removing zfs 2.3.x as upstream actively supports two versions. The linked PR will change the default, which I'd planned to do anyway prior to 26.05.

You can already upgrade zfs in your configuration by setting `boot.zfs.package = pkgs.zfs_2_4`
