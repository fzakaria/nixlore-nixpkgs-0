From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Fri, 12 Dec 2025 17:33:07 +0000
Message-ID: <468844.c3647486941@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#issuecomment-3647486941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is certainly a way forward.  I wonder if this all could be done better somehow.  It's like a single package, only built in 2-3 derivations for convenience of writing them.  But things like overrides then get more complicated &ndash; and maybe it's easiest to do by overlays as it is now.
