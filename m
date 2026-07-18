From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 18 Jul 2026 21:42:26 +0000
Message-ID: <506184.c5013034934@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5013034934
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://surface.hexdocs.pm/Mix.Tasks.Compile.Surface.html#module-options

`hooks_output_dir` is the config key that changes this.

Why it's trying to delete project files is a bit unclear to me.

Can you share your build target? Is it https://github.com/bonfire-networks/bonfire-app on main?
