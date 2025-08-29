From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: package update restarts all instances
Date: Fri, 29 Aug 2025 12:52:39 +0000
Message-ID: <438214.c3236944178@nixpkgs.nixlore.dev>
In-Reply-To: <438214@nixpkgs.nixlore.dev>
References: <438214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438214#issuecomment-3236944178
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incus updates should already not affect instances, unless you changed `virtualisation.incus.softDaemonRestart` from its default of true.

Please provide more information, and if possible a simple reproducer.
