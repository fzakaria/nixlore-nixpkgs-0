From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add WorkingDirectory
Date: Mon, 11 Aug 2025 01:23:42 +0000
Message-ID: <432214.r3103836635@nixpkgs.nixlore.dev>
In-Reply-To: <432214@nixpkgs.nixlore.dev>
References: <432214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432214#pullrequestreview-3103836635
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I actually agree with the others that this shouldn’t be an option. In practice very few will likely override dataDir itself, and I suspect almost nobody will care enough to split the workingDirectory. I think it’s fine to be opinionated and not expose every systemd option that users can easily override themselves. 

Anyway, I’ll approve this as is because my opinions aside this should accomplish the goal.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
