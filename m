From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: 25.09.0 -> 25.09.1
Date: Sat, 13 Dec 2025 03:26:57 +0000
Message-ID: <470037.c3648855805@nixpkgs.nixlore.dev>
In-Reply-To: <470037@nixpkgs.nixlore.dev>
References: <470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470037#issuecomment-3648855805
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I don't care that much, I think the risk is low and the patch here will only live for a short time in nixpkgs.

That said, it seems pretty clear to me the published guidance is to use full SHA diffs, which require full_index=1 on GitHub. https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches
