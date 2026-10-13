From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Tue, 13 Oct 2026 17:38:58 +0000
Message-ID: <573009.c6151500865@nixpkgs.nixlore.dev>
In-Reply-To: <573009@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#issuecomment-6151500865
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't currently have plans on extending the module for PG support. I'd be open to reviewing a PR that does so, but I'm personally ok with the sqlite db for now.

If someone is touching the module though, I'd encourage renaming extraConfig -> settings. :)
