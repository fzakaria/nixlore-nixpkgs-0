From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Mon, 02 Feb 2026 15:08:30 +0000
Message-ID: <484623.c3835702829@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3835702829
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thats my preferred solution as well. 

But the commit 9fdf702 (introduction of the bug) tried to replace the hostname with the fqdn here.

So if we want to keep the functionality since 9fdf702 intact - my proposal would neither break the build nor the compatibility with 9fdf702 - as quick fix. 

This would un-break the build and buy us some time to start a discussion - upstream within the zsh team.
