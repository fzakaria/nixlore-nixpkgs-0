From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Thu, 11 Dec 2025 20:50:42 +0000
Message-ID: <469894.c3643731223@nixpkgs.nixlore.dev>
In-Reply-To: <469894@nixpkgs.nixlore.dev>
References: <469894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469894#issuecomment-3643731223
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue somehow does seem to not be reproducible. We've had users signaling exactly this issue in the R on Nix matrix room, but none of us were able to reproduce. It seems to only affect certain people with specific configurations... I have no idea why, but it might be related to Qt somehow as that seemed to be the only differing factor amongst ourselves (there was supposedly an update to Qt recently and issues started then).
