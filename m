From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sun, 23 Nov 2025 08:35:20 +0000
Message-ID: <463065.c3567627801@nixpkgs.nixlore.dev>
In-Reply-To: <463065@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#issuecomment-3567627801
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't use home-manager, so I can't speak to that, but I think writing directly to /home is frowned upon in the nix world, since it generally isn't reproducible. (different permissions etc.) The better option would be to leave it up to the user or handling it with home-manager instead of doing it directly in the package.

Also, please format your file again because the checks are failing.
