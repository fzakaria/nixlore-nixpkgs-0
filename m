From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] librewolf-bin-unwrapped: 146.0.1-1 -> 147.0.1-3, fix update script
Date: Sun, 25 Jan 2026 15:50:07 +0000
Message-ID: <483430.r3703990412@nixpkgs.nixlore.dev>
In-Reply-To: <483430@nixpkgs.nixlore.dev>
References: <483430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483430#pullrequestreview-3703990412
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Strictly speaking this is a breaking change because it drops support for `i686-linux` - however that's due to upstream itself dropping support in their binary releases, and the security implications outweigh this.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
