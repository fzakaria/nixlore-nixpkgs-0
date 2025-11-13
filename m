From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: Change ROOT_URL default to use server protocol
Date: Thu, 13 Nov 2025 14:49:17 +0000
Message-ID: <461130.c3528177539@nixpkgs.nixlore.dev>
In-Reply-To: <461130@nixpkgs.nixlore.dev>
References: <461130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461130#issuecomment-3528177539
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be inclined to remove all these options and let the upstream defaults take effect. Granted I haven't reviewed the whole module yet to understand why/if we need them here.
