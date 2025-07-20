From: "rageblob" <rageblob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat(kde): introduce Plasma6 styling plugin `Klassy`
Date: Sun, 20 Jul 2025 13:44:10 +0000
Message-ID: <426928.c3094528097@nixpkgs.nixlore.dev>
In-Reply-To: <426928@nixpkgs.nixlore.dev>
References: <426928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426928#issuecomment-3094528097
X-GitHub-Login: rageblob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file needs to be moved from `pkgs/kde/plasma`, as that directory is reserved for official Plasma packages. It should probably go into `pkgs/by-name`, since it doesn't use any of the shared KDE infrastructure anyway. Also, it is currently not actually possible to refer to the package you defined from anywhere, which also implies you have not actually tested this.

Thank you for the feedback. I'll move it to `pkgs/by-name/kl` then.
Regarding the testing aspect. This is my first contribution to a FOSS project, and I have no background in software testing. I'll read the docs on this and come back with the proper changes later.
