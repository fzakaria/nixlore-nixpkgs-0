From: "sgsunder" <sgsunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.arcmenu: 67.2 -> 69.2
Date: Thu, 11 Jun 2026 13:11:50 +0000
Message-ID: <523506.c4680920257@nixpkgs.nixlore.dev>
In-Reply-To: <523506@nixpkgs.nixlore.dev>
References: <523506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523506#issuecomment-4680920257
X-GitHub-Login: sgsunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like some of the dconf parameters got renamed, so you would need to update your home manager with what the new ones should be.

I can roll back this PR to 69.0, if that's considered a breaking change.
