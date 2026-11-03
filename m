From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 03 Nov 2026 09:03:54 +0000
Message-ID: <524420.c6599538961@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-6599538961
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I've also been working on some changes on my own branch to send here. They mostly overlap, so I'll just suggest some of the main differences/changes that I would prefer. 

The major difference is that I moved all the traefik configuration into a documentation example, and dropped it from pelican-wings as well, but we can just leave it out of the docs if you prefer though: https://github.com/nullcubee/nixpkgs/commit/752668fc2fb0dfbfb53d8f7a3ab7bd2ff576c3a4 and https://github.com/nullcubee/nixpkgs/commit/7a1b7323ae4bc843ab7576c51c97c62f091ef6ce
