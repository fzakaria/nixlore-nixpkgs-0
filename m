From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: 8.4.6 -> 8.4.8, mysql-shell-innovation: 9.4.0 -> 9.6.0
Date: Sun, 11 Jan 2026 02:38:53 +0000
Message-ID: <465893.c3733851526@nixpkgs.nixlore.dev>
In-Reply-To: <465893@nixpkgs.nixlore.dev>
References: <465893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465893#issuecomment-3733851526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you building the package without the sandbox being enabled? That shouldn't leak in the nix build otherwise.
