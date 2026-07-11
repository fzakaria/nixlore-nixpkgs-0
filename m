From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: 4.4.0 -> 4.4.1
Date: Sat, 11 Jul 2026 11:44:27 +0000
Message-ID: <539361.c4945377489@nixpkgs.nixlore.dev>
In-Reply-To: <539361@nixpkgs.nixlore.dev>
References: <539361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539361#issuecomment-4945377489
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a backport to 26.05 as the current 4.4.0 has a bug that removes current-home of home-manager on nix-clean with an age specified.
