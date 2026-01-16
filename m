From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] erlang_28: 28.3 -> 28.3.1
Date: Fri, 16 Jan 2026 16:20:10 +0000
Message-ID: <480122.c3760810799@nixpkgs.nixlore.dev>
In-Reply-To: <480122@nixpkgs.nixlore.dev>
References: <480122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480122#issuecomment-3760810799
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer going to run review builds for mercury or packages that depend on it. It can take an hour to build, and if you run for multiple systems it can take another hour for nixpkgs-review to assemble the env due to what looks like recursive directory conflicts.
