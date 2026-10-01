From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Thu, 01 Oct 2026 23:23:34 +0000
Message-ID: <565441.c5942600418@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5942600418
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `nix eval -f default.nix lib.teams.gaming.members --json | jq .[].github`, it's neat to see `members` automatically get populated. :+1:
