From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Wed, 28 Jan 2026 21:00:34 +0000
Message-ID: <484623.c3813908828@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3813908828
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, that seems to be the offending (build time) line, can we we move this functionality from build to runtime?
