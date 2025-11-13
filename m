From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 22:59:58 +0000
Message-ID: <460970.rc2525200051@nixpkgs.nixlore.dev>
In-Reply-To: <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.patch.db2196874a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525200051
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

> the number shouldn't be taken exactly as is in terms of closure size increase on typical system

> The niche that emacs-small would serve are users who want to introduce Emacs into their systems with as few added dependencies as possible. For example, users who want to use Emacs on hardware where storage size is a concern. It also would serve users on platforms where it may be the case that the pre-existing emacs variants have incompatible dependencies that aren't buildable on the system for whatever reason. Another use case could be on live isos on TTY where the user wants to use Emacs to navigate the running system but doesn't want to spend the unnecessary bandwith on unneeded dependencies or wants to build an ISO but wants to make it as small as possible.

My gut feeling is that when taking the whole system into consideration, the closure diff will be very small.  Anyway, please provide data to support your claim.
