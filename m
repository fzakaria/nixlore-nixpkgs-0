From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: small improvements
Date: Sat, 12 Sep 2026 21:44:14 +0000
Message-ID: <562338.c5648891723@nixpkgs.nixlore.dev>
In-Reply-To: <562338@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338#issuecomment-5648891723
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would probably be good to add some explanation of what this change accomplishes? Also, there are some actually meaningful permissions changes in there (adding write permissions for all users for the log dirs, if I understand correctly). Maybe you could comment on the impact this has.

For what it's worth, I contributed this initially but don't have merge permissions on Nixpkgs and don't actively use this infrastructure right now.
