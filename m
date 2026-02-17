From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 23:45:47 +0000
Message-ID: <469865.c3917665161@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3917665161
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finalAttrs was not the issue. The issue is that you updated the branch, so devpi-ldap needs to build for python314 but fails because python314 has broken a lot of things in nixpkgs. Either way your changes are not the cause of this. You can stay on rec but I would still suggest going back to finalAttrs. Dw your pr should be merged soon.
