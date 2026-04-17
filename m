From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.12 -> 15.0.0, forgejo: 14.0.4 -> 15.0.0
Date: Fri, 17 Apr 2026 02:35:57 +0000
Message-ID: <510639.c4264897330@nixpkgs.nixlore.dev>
In-Reply-To: <510639@nixpkgs.nixlore.dev>
References: <510639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510639#issuecomment-4264897330
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think it probably makes sense to label them both as lts since v15 technically is. Setting to false would also make the actual lts package non-lts. (If really only in name only)

I favor the separate files version myself, because it sidesteps these edges, but it does duplicate things.
